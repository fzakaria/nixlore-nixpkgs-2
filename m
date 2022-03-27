From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome: be pipewire by default
Date: Sun, 27 Mar 2022 15:06:40 +0000
Message-ID: <163075.rc835920990@nixpkgs.nixlore.dev>
In-Reply-To: <163075.patch.37112c799d3b@nixpkgs.nixlore.dev>
References: <163075@nixpkgs.nixlore.dev> <163075.patch.37112c799d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075#discussion_r835920990
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -367,6 +366,9 @@ in
>        services.gnome.tracker.enable = mkDefault true;
>        services.hardware.bolt.enable = mkDefault true;
>        services.packagekit.enable = mkDefault true;
> +      services.pipewire.enable = mkDefault true;
> +      services.pipewire.pulse.enable = mkDefault true;

Looking at Nixpkgs some more, this will probably not interact with the ISO well:

https://github.com/NixOS/nixpkgs/blob/68bf774de230d7e8e3e5a51f303ea6576fd5e919/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix#L36

There is also the following but that only seems to be used by the OVA, which is Plasma only at the moment:

https://github.com/NixOS/nixpkgs/blob/68bf774de230d7e8e3e5a51f303ea6576fd5e919/nixos/modules/profiles/graphical.nix#L17
