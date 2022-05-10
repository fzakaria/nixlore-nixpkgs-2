From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Tue, 10 May 2022 22:44:21 +0000
Message-ID: <172009.rc869733011@nixpkgs.nixlore.dev>
In-Reply-To: <172009.rc869056261@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.rc869056261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r869733011
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/v4_0.nix b/pkgs/servers/nosql/mongodb/v4_0.nix
> @@ -11,7 +11,11 @@ let
> [...]
>    version = "4.0.27";
>    sha256 = "sha256-ct33mnK4pszhYM4Is7j0GZQRyi8i8Qmy0wcklyq5LjM=";
> -  patches =
> -    [ ./forget-build-dependencies.patch ./mozjs-45_fix-3-byte-opcode.patch ]
> +  patches = [
> +    ./forget-build-dependencies.patch
> +    ./mozjs-45_fix-3-byte-opcode.patch
> +    ./mongodb-4.4.1-gcc11.patch # https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-db/mongodb/files/mongodb-4.4.1-gcc11.patch

Either the GitHub mirror or this [URL](https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-db/mongodb/files/mongodb-4.4.1-gcc11.patch?id=9bcbb4f7a076e7839c55678123c67a1c7b838237) should be fine.

> Also, we probably would need to combo patches + fetchpatch :package: 

I see no problem in this, this also happen in other packages.
