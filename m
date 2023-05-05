From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages.{triton,manta}: repackage using buildNpmPackage
Date: Fri, 05 May 2023 19:34:22 +0000
Message-ID: <230158.rc1186440333@nixpkgs.nixlore.dev>
In-Reply-To: <230158.patch.60737bc2d103@nixpkgs.nixlore.dev>
References: <230158@nixpkgs.nixlore.dev> <230158.patch.60737bc2d103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230158#discussion_r1186440333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/manta/default.nix b/pkgs/tools/admin/manta/default.nix
> @@ -0,0 +1,62 @@
> +{ lib, buildNpmPackage, fetchurl, nodejs, installShellFiles, testers, node-manta }:
> +
> +let
> +  source = builtins.fromJSON (builtins.readFile ./source.json);

```suggestion
  source = lib.importJSON ./source.json;
```
