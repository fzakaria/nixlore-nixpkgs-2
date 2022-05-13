From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Fri, 13 May 2022 18:09:52 +0000
Message-ID: <172009.rc872653919@nixpkgs.nixlore.dev>
In-Reply-To: <172009@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r872653919
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/v4_0.nix b/pkgs/servers/nosql/mongodb/v4_0.nix
> @@ -11,7 +11,15 @@ let
> [...]
> -  patches =
> -    [ ./forget-build-dependencies.patch ./mozjs-45_fix-3-byte-opcode.patch ]
> +  patches = [
> +    ./forget-build-dependencies.patch
> +    ./mozjs-45_fix-3-byte-opcode.patch
> +    ./mongodb-4.0-glibc-2.34.patch # https://github.com/NixOS/nixpkgs/issues/171928
> +   (fetchpatch {
> +      name = "mongodb-4.4.1-gcc11.patch";

Patch doesn't apply on 4.0, is there a reason we want to keep it around? My proposal is to just get rid of version 4.0.

According to https://endoflife.date/mongodb it's EOL anyway.
