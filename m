From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Tue, 22 Mar 2022 10:28:29 +0000
Message-ID: <164943.rc832012017@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc831186328@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc831186328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r832012017
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,366 @@
> [...]
> +      default = {};
> +      type = systemdUtils.types.slices;
> +      description = "Definition of slice configurations.";
> +    };
> +  };
> +
> +  config = mkIf (config.boot.initrd.enable && cfg.enable) {
> +    system.build = { inherit initialRamdisk stage1Units; };

I just found it quite useful for debugging the /etc/systemd/system directory
