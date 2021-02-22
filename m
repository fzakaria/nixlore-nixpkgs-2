From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Mon, 22 Feb 2021 22:16:13 +0000
Message-ID: <100057.rc580631621@nixpkgs.nixlore.dev>
In-Reply-To: <100057.rc567475027@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev> <100057.rc567475027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#discussion_r580631621
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -184,15 +183,12 @@ in
>  
>    config = mkMerge [
>      (mkIf cfg.enable {
> -      services.xserver.desktopManager.session = singleton {
> -        name = "plasma5";
> -        bgSupport = true;
> -        start = startplasma;

Now startplasma is called in services.xserver.displayManager.setupCommands
