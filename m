From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Fri, 21 Jul 2023 21:23:02 +0000
Message-ID: <242098.rc1271120272@nixpkgs.nixlore.dev>
In-Reply-To: <242098.rc1269891427@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev> <242098.rc1269891427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#discussion_r1271120272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -49,22 +79,30 @@ in
> [...]
> +    # it when empty.
>      environment.sessionVariables = {
>        NIX_PATH = cfg.nixPath;
>      };
>  
> -    system.activationScripts.nix-channel = stringAfter [ "etc" "users" ]
> -      ''
> +    nix.settings.nix-path = mkIf (! cfg.channel.enable) (mkDefault "");

By default nix-path is left empty which means it default to NIX_PATH env. When we explicitly set it to empty, that is no longer the case and things completely break for many tools which makes this option rather useless.


```
 ➜ nix show-config | rg nix-path
nix-path = nixpkgs=/nix/store/x6ly3m0dylzsbrgz0sx937xxcyswr2yp-source nixos=/nix/store/x6ly3m0dylzsbrgz0sx937xxcyswr2yp-source nixos-config=/etc/nixos/configuration.nix

 ➜ (unset NIX_PATH; nix show-config | rg nix-path)
nix-path =

 ➜ (unset NIX_PATH; nix --option nix-path "" show-config | rg nix-path)
nix-path =

 ➜ nix --option nix-path "" show-config | rg nix-path
nix-path =
```
