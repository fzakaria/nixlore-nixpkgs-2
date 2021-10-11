From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: improved swtpm support
Date: Mon, 11 Oct 2021 15:07:35 +0000
Message-ID: <141242.rc726202912@nixpkgs.nixlore.dev>
In-Reply-To: <141242.patch.b2c759e4ad5e@nixpkgs.nixlore.dev>
References: <141242@nixpkgs.nixlore.dev> <141242.patch.b2c759e4ad5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141242#discussion_r726202912
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -243,7 +252,8 @@ in {
>          ] ++ cfg.extraOptions);
>  
>        path = [ cfg.qemuPackage ] # libvirtd requires qemu-img to manage disk images
> -             ++ optional vswitch.enable vswitch.package;
> +             ++ optional vswitch.enable vswitch.package
> +             ++ optionals cfg.qemuSwtpm [pkgs.swtpm pkgs.gnutls];

```suggestion
             ++ optionals cfg.qemuSwtpm [ pkgs.swtpm pkgs.gnutls ];
```
