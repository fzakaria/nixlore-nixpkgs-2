From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.bootstrap_cmds: update to 121
Date: Thu, 28 Jan 2021 16:33:51 +0000
Message-ID: <109052.rc566235557@nixpkgs.nixlore.dev>
In-Reply-To: <109052.patch.84410e29df37@nixpkgs.nixlore.dev>
References: <109052@nixpkgs.nixlore.dev> <109052.patch.84410e29df37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109052#discussion_r566235557
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/default.nix
> @@ -1,29 +1,18 @@
> -{ lib, appleDerivation, yacc, flex }:
> +{ lib, appleDerivation, pname, version, yacc, flex }:
>  
>  appleDerivation {
>    nativeBuildInputs = [ yacc flex ];
>  
> +  sourceRoot="${pname}-${version}/migcom.tproj";

Passing `pname` and `version` via scope is somewhat non-standard in nixpkgs. I don't understand why we need to go to such lengths just to not have `cd migcom.tproj`.
