From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Wed, 12 Jul 2023 18:47:06 +0000
Message-ID: <242681.rc1261597294@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1261590091@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1261590091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1261597294
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +let
> +  gi_crystal = crystal.buildCrystalPackage {
> +    name = "gi-crystal";
> +
> +    src = fetchFromGitHub {
> +      owner = "hugopl";
> +      repo = "gi-crystal";
> +      rev = "refs/tags/v0.16.0";

```
error: undefined variable 'version'

       at /home/sunder/repos/nixpkgs/pkgs/applications/misc/collision/default.nix:20:27:

           19|       repo = "gi-crystal";
           20|       rev = "refs/tags/v${version}";
             |                           ^
           21|       hash = "sha256-ij4U8BoSNHpkh5SmvoH5anGB/ZdvmC5zDwJCusR/s/c=";
 ```
 maybe if move this into gi-crystal/default.nix, it might work.
