From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tippecanoe:_1.36.0_=E2=86=92_2.6.0?=
Date: Mon, 12 Sep 2022 20:34:34 +0000
Message-ID: <190958.rc968906841@nixpkgs.nixlore.dev>
In-Reply-To: <190958.patch.f10dda1a3340@nixpkgs.nixlore.dev>
References: <190958@nixpkgs.nixlore.dev> <190958.patch.f10dda1a3340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190958#discussion_r968906841
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tippecanoe/default.nix b/pkgs/applications/misc/tippecanoe/default.nix
> @@ -19,12 +19,16 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>    doCheck = true;
>  
> +  passthru.tests.version = testers.testVersion {

More reliable would be to self-reference using the `finalAttrs.finalPackage` mechanism https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
