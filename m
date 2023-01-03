From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/activation-script: add option to diff system on user activation
Date: Tue, 03 Jan 2023 18:26:31 +0000
Message-ID: <208902.rc1060846612@nixpkgs.nixlore.dev>
In-Reply-To: <208902.patch.846dbcc597c4@nixpkgs.nixlore.dev>
References: <208902@nixpkgs.nixlore.dev> <208902.patch.846dbcc597c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208902#discussion_r1060846612
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -181,7 +181,13 @@ in
> [...]
>        };
> +    };
>  
> +    system.showSystemDiffOnRebuild = mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      example = true;
> +      description = lib.mdDoc "Wether to diff the system against the currenly activated one on a NixOS system activation.";

You can use `mkEnableOption (mdDoc "...")` here
