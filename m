From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: Allow setting keymap without font
Date: Sat, 30 Apr 2022 21:22:36 +0000
Message-ID: <170131.rc862397305@nixpkgs.nixlore.dev>
In-Reply-To: <170131.patch.18363cad97e9@nixpkgs.nixlore.dev>
References: <170131@nixpkgs.nixlore.dev> <170131.patch.18363cad97e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170131#discussion_r862397305
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -180,7 +183,7 @@ in
>          ];
>        })
>  
> -      (mkIf cfg.earlySetup {
> +      (mkIf (cfg.earlySetup && !config.boot.inird.systemd.enable) {

typo here "inird"
