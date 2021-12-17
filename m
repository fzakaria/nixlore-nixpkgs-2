From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos: turn vmWithBootLoader into option (`nixos-rebuild build-vm`)
Date: Fri, 17 Dec 2021 13:23:10 +0000
Message-ID: <151082.rc771390606@nixpkgs.nixlore.dev>
In-Reply-To: <151082.rc771380776@nixpkgs.nixlore.dev>
References: <151082@nixpkgs.nixlore.dev> <151082.rc771380776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151082#discussion_r771390606
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -59,16 +41,16 @@
> [...]
>                      ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
>                    system.nixos.revision = final.mkIf (self ? rev) self.rev;
>  
>                    system.build = {
> -                    vm = vmConfig.system.build.vm;
> -                    vmWithBootLoader = vmWithBootLoaderConfig.system.build.vm;
> +                    vm = config.virtualisation.vmVariant.system.build.vm;
> +                    vmWithBootLoader = config.virtualisation.vmVariantWithBootLoader.system.build.vm;

I've confirmed that it works, but I don't get why.

`extendModules` reuses the modules that were passed to `evalModules`, in this case one containing `system.build.vm = config.virtualisation.vmVariant.system.build.vm;`, so why doesn't `qemu-vm.nix` collide with that?
