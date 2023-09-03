From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] LuaJIT: 2.0.5-2022-09-13, 2.1.0-2022-10-04 -> 2.0.1693340858, 2.1.1693350652
Date: Sun, 03 Sep 2023 08:02:40 +0000
Message-ID: <252900.rc1314165876@nixpkgs.nixlore.dev>
In-Reply-To: <252900.patch.64566a5234b5@nixpkgs.nixlore.dev>
References: <252900@nixpkgs.nixlore.dev> <252900.patch.64566a5234b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252900#discussion_r1314165876
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/2.0.nix b/pkgs/development/interpreters/luajit/2.0.nix
> @@ -1,13 +1,13 @@
>  { self, callPackage, fetchFromGitHub, lib, passthruFun }:
>  
> -callPackage ./default.nix {
> -  version = "2.0.5-2022-09-13";
> +callPackage ./default.nix rec {
> +  version = "2.0.${lib.fileContents ${src}/.relver}";

Please, no import-from-derivation in nixpkgs.  `src` is a derivation that needs to be built.  The `version` attribute must not depend on its result.
