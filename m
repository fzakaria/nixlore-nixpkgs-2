From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 1.18.2-1 -> 1.18.3-0
Date: Sun, 05 Feb 2023 23:05:53 +0000
Message-ID: <214298.rc1096825476@nixpkgs.nixlore.dev>
In-Reply-To: <214298.patch.38e0e4511807@nixpkgs.nixlore.dev>
References: <214298@nixpkgs.nixlore.dev> <214298.patch.38e0e4511807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214298#discussion_r1096825476
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -59,12 +65,60 @@ buildGoModule rec {
> [...]
> +
> +    sha256=$(cut --delimiter " " --fields 1 "$checksum_file")
> +    sri_hash=$(nix hash to-sri --type sha256 "$sha256")
> +
> +    archive_url=$(jq -r .gz "$stable")
> +
> +    update-source-version "${pname}" "$version" "$sri_hash" "$archive_url"
> +  '';

considering `writeShellApplication` does most of the setup for us, that seems like a better fit?:
```suggestion
  passthru.updateScript = let
    name = "update-forgejo";
  in  "${writeShellApplication {
    inherit name;
    runtimeInputs = [
      common-updater-scripts
      coreutils
      curl
      jq
      nix
    ];
    text = ''
      releases=$(mktemp --suffix ".json")
      curl "https://codeberg.org/api/v1/repos/forgejo/forgejo/releases?draft=false&pre-release=false&limit=1" \
        --silent \
        --header "accept: application/json" \
        --output "$releases"

      stable=$(mktemp --suffix ".json")
      jq '.[0]
        | .tag_name[1:] as $version
        | ("forgejo-src-\($version).tar.gz") as $filename
        | { $version, html_url } + (.assets | map(select(.name | startswith($filename)) | {(.name | split(".") | last): .browser_download_url}) | add)' \
        "$releases" >"$stable"

      version=$(jq -r .version "$stable")
      release_url=$(jq -r .html_url "$stable")

      if [[ "${version}" = "$version" ]]; then
        echo "No new version found (already at $version)"
        exit 0
      fi

      echo "Release: $release_url"

      checksum_file=$(mktemp)
      checksum_url=$(jq -r .sha256 "$stable")
      curl "$checksum_url" --silent --output "$checksum_file"

      sha256=$(cut --delimiter " " --fields 1 "$checksum_file")
      sri_hash=$(nix hash to-sri --type sha256 "$sha256")

      archive_url=$(jq -r .gz "$stable")

      update-source-version "${pname}" "$version" "$sri_hash" "$archive_url"
    '';
  }}/bin/${name}";
```
