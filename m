From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.optionalAttrs
Date: Wed, 15 Feb 2023 18:26:22 +0000
Message-ID: <216365.rc1107536029@nixpkgs.nixlore.dev>
In-Reply-To: <216365.rc1106813966@nixpkgs.nixlore.dev>
References: <216365@nixpkgs.nixlore.dev> <216365.rc1106813966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216365#discussion_r1107536029
X-GitHub-Login: Stunkymonkey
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

I removed my changes to this file. No idea how to import lib here.
