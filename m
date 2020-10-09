From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Fri, 09 Oct 2020 16:05:37 +0000
Message-ID: <100057.rc502531601@nixpkgs.nixlore.dev>
In-Reply-To: <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev> <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#discussion_r502531601
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -184,11 +182,9 @@ in
> [...]
>      (mkIf cfg.enable {
> -      services.xserver.desktopManager.session = singleton {
> -        name = "plasma5";
> -        bgSupport = true;
> -        start = startplasma;
> -      };
> +      services.xserver.displayManager.sessionPackages = [ (plasma5.plasma-workspace.overrideAttrs(old:{
> +        passthru.providedSessions=["plasma" "plasmawayland"];

I think you can just add this to `plasma-workspace`, or does libsForQt5.mkDerivation make it so you cant?
