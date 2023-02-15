From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.optionalAttrs
Date: Wed, 15 Feb 2023 20:16:23 +0000
Message-ID: <216365.rc1107675630@nixpkgs.nixlore.dev>
In-Reply-To: <216365.rc1106813966@nixpkgs.nixlore.dev>
References: <216365@nixpkgs.nixlore.dev> <216365.rc1106813966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216365#discussion_r1107675630
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/release/source-tarball.nix b/pkgs/build-support/release/source-tarball.nix
> @@ -117,7 +117,7 @@ stdenv.mkDerivation (
>        version = version + versionSuffix;
>      };
>  
> -    meta = (if args ? meta then args.meta else {}) // {
> +    meta = (lib.optionalAttrs (args ? meta) args.meta) // {

Try replacing the reference to `args` in this line with `(builtins.removeAttrs args [ "lib" ])`: https://github.com/NixOS/nixpkgs/blob/63b5955814db30d2e2ff7157aaa5665b502ed2f4/pkgs/build-support/release/source-tarball.nix#L76
