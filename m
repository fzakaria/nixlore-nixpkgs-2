From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: 7.3.2 -> 8.2.0
Date: Sat, 08 Aug 2020 05:09:57 +0000
Message-ID: <94886.rc467363498@nixpkgs.nixlore.dev>
In-Reply-To: <94886.rc467358037@nixpkgs.nixlore.dev>
References: <94886@nixpkgs.nixlore.dev> <94886.rc467358037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94886#discussion_r467363498
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/build-bs-platform.nix b/pkgs/development/compilers/bs-platform/build-bs-platform.nix
> @@ -46,7 +47,7 @@ stdenv.mkDerivation rec {
>    buildPhase = ''
>      # This is an unfortunate name, but it's actually how to build a release
>      # binary for BuckleScript
> -    node scripts/install.js
> +    npm run postinstall

yeah essentially now it's the same thing but in case the location of script or something changes the npm script name will stay the same. That's being said if something like that happens our prePatch phase would start failing so this doesn't help much.
