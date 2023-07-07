From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atop: Fix regression in enabling atop units
Date: Fri, 07 Jul 2023 20:19:38 +0000
Message-ID: <240774.rc1256422025@nixpkgs.nixlore.dev>
In-Reply-To: <240774.patch.8f4f1ce005ce@nixpkgs.nixlore.dev>
References: <240774@nixpkgs.nixlore.dev> <240774.patch.8f4f1ce005ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240774#discussion_r1256422025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/atop.nix b/nixos/modules/programs/atop.nix
> @@ -136,36 +136,37 @@ in
> [...]
> +            // mkService cfg.atopgpu.enable "atopgpu" [ atop ] { };
> +          timers = mkTimer cfg.atopRotateTimer.enable "atop-rotate" [ atop ] { };
>          };
>  
>        security.wrappers = lib.mkIf cfg.setuidWrapper.enable {
>          atop =
> -          { setuid = true;
> +          {

```suggestion
        atop = {
```
