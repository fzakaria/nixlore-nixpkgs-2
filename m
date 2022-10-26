From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: move enable option out of let in
Date: Wed, 26 Oct 2022 15:38:46 +0000
Message-ID: <197867.rc1005851931@nixpkgs.nixlore.dev>
In-Reply-To: <197867.rc1005660249@nixpkgs.nixlore.dev>
References: <197867@nixpkgs.nixlore.dev> <197867.rc1005660249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197867#discussion_r1005851931
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -34,14 +34,17 @@ let
> [...]
> -  setVconsole = !config.boot.isContainer;
>  in
>  
>  {
>    ###### interface
>  
>    options.console  = {
> +    enable = mkEnableOption (lib.mdDoc "vconsole") // {

I know, and it's not very hepful.
I would probably interpret it as "enable virtual console", which is not what it does: the virtual console can only be disable by recompiling the kernel.
