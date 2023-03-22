From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/flatpak: fix launching flatpaks with `DBusActivatable=true`
Date: Wed, 22 Mar 2023 22:52:15 +0000
Message-ID: <222569.rc1145485657@nixpkgs.nixlore.dev>
In-Reply-To: <222569.patch.611491f36978@nixpkgs.nixlore.dev>
References: <222569@nixpkgs.nixlore.dev> <222569.patch.611491f36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222569#discussion_r1145485657
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
> @@ -34,6 +34,8 @@ in {
>  
>      services.dbus.packages = [ pkgs.flatpak ];
>  
> +    services.dbus.implementation = "broker";

This needs explanation. I don't think it's ok for us to be changing the dbus implementation on people like this.
