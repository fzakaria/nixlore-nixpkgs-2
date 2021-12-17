From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos: turn vmWithBootLoader into option (`nixos-rebuild build-vm`)
Date: Fri, 17 Dec 2021 13:26:40 +0000
Message-ID: <151082.rc771392869@nixpkgs.nixlore.dev>
In-Reply-To: <151082.rc771380776@nixpkgs.nixlore.dev>
References: <151082@nixpkgs.nixlore.dev> <151082.rc771380776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151082#discussion_r771392869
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

But it is imported [here](https://github.com/NixOS/nixpkgs/pull/151082/files#diff-50176a86aa4300bb428500e2ff1d920bb67b8a216cf3e173e2896b5801645eaaR8-R10), I'd expect things to clash there
