From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-init: Merge mdraid module into swraid
Date: Fri, 15 Apr 2022 18:42:17 +0000
Message-ID: <168793.rc851430813@nixpkgs.nixlore.dev>
In-Reply-To: <168793.patch.01bc138a8ef2@nixpkgs.nixlore.dev>
References: <168793@nixpkgs.nixlore.dev> <168793.patch.01bc138a8ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168793#discussion_r851430813
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/swraid.nix b/nixos/modules/tasks/swraid.nix
> @@ -1,17 +1,43 @@
> [...]
> +      type = lib.types.lines;
> +      default = "";
> +    };
> +  };
> 
> -  boot.initrd.availableKernelModules = [ "md_mod" "raid0" "raid1" "raid10" "raid456" ];
> +  config = {
> +    environment.systemPackages = lib.mkIf (config.boot.initrd.systemd.enable -> cfg.enable) [ pkgs.mdadm ];

Removing these from stage 2 when systemd stage 1 isn't enabled might be reaching.
