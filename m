From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 1.18.2-1 -> 1.18.3-0
Date: Sun, 05 Feb 2023 23:09:15 +0000
Message-ID: <214298.rc1096825938@nixpkgs.nixlore.dev>
In-Reply-To: <214298.patch.38e0e4511807@nixpkgs.nixlore.dev>
References: <214298@nixpkgs.nixlore.dev> <214298.patch.38e0e4511807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214298#discussion_r1096825938
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -59,12 +65,60 @@ buildGoModule rec {
> [...]
> +    echo "Release: $release_url"
> +
> +    checksum_file=$(mktemp)
> +    checksum_url=$(jq -r .sha256 "$stable")
> +    curl "$checksum_url" --silent --output "$checksum_file"
> +
> +    sha256=$(cut --delimiter " " --fields 1 "$checksum_file")
> +    sri_hash=$(nix hash to-sri --type sha256 "$sha256")

nit: this seems like it would read better with pipelines, and saves you from cleaning up the tempfile:
```suggestion
    sri_hash=$(nix hash to-sri --type sha256 "$(curl "$(jq -r .sha256 "$stable")" --silent | cut --delimiter " " --fields 1)")
```
