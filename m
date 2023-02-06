From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 1.18.2-1 -> 1.18.3-0
Date: Mon, 06 Feb 2023 01:07:23 +0000
Message-ID: <214298.rc1096857274@nixpkgs.nixlore.dev>
In-Reply-To: <214298.rc1096825476@nixpkgs.nixlore.dev>
References: <214298@nixpkgs.nixlore.dev> <214298.rc1096825476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214298#discussion_r1096857274
X-GitHub-Login: emilylange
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

Good call!
I just exchanged the `let name = ""; in` with `lib.getExe` :)
