From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atop: Fix regression in enabling atop units
Date: Sat, 08 Jul 2023 13:24:49 +0000
Message-ID: <240774.rc1257267294@nixpkgs.nixlore.dev>
In-Reply-To: <240774.rc1256422025@nixpkgs.nixlore.dev>
References: <240774@nixpkgs.nixlore.dev> <240774.rc1256422025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240774#discussion_r1257267294
X-GitHub-Login: tollb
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

Updated, as requested. I had run the previous code through nixpkgs-fmt and it had suggested the formatting change. However, it also accepts your variation, which I agree looks better.
