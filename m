From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: improved swtpm support
Date: Thu, 14 Oct 2021 14:33:28 +0000
Message-ID: <141242.rc729047285@nixpkgs.nixlore.dev>
In-Reply-To: <141242.patch.b2c759e4ad5e@nixpkgs.nixlore.dev>
References: <141242@nixpkgs.nixlore.dev> <141242.patch.b2c759e4ad5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141242#discussion_r729047285
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -243,7 +251,8 @@ in {
>          ] ++ cfg.extraOptions);
>  
>        path = [ cfg.qemuPackage ] # libvirtd requires qemu-img to manage disk images
> -             ++ optional vswitch.enable vswitch.package;
> +             ++ optional vswitch.enable vswitch.package
> +             ++ optionals cfg.qemuSwtpm [ pkgs.swtpm pkgs.gnutls ];

What is gnutls used for?
