From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: move enable option out of let in
Date: Wed, 26 Oct 2022 13:12:34 +0000
Message-ID: <197867.rc1005660249@nixpkgs.nixlore.dev>
In-Reply-To: <197867.patch.5f03b6ddfc27@nixpkgs.nixlore.dev>
References: <197867@nixpkgs.nixlore.dev> <197867.patch.5f03b6ddfc27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197867#discussion_r1005660249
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

Some description of what this module does exactly wouldn't hurt.
Like "Enable configuration of the Linux virtual console".
