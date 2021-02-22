From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Mon, 22 Feb 2021 17:29:31 +0000
Message-ID: <114000.rc580440939@nixpkgs.nixlore.dev>
In-Reply-To: <114000.patch.9e84dc00b007@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev> <114000.patch.9e84dc00b007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#discussion_r580440939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -47,15 +47,15 @@ in
>        };
>  
>        themePackages = mkOption {
> -        default = [ nixosBreezePlymouth ];
> +        default = [ ] ++ lib.optional (cfg.theme == "breeze") nixosBreezePlymouth;

```suggestion
        default = lib.optional (cfg.theme == "breeze") nixosBreezePlymouth;
```
