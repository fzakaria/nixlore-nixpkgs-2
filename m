From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mdadm monitor service
Date: Sun, 10 Sep 2023 14:50:10 +0000
Message-ID: <123466.rc1320783837@nixpkgs.nixlore.dev>
In-Reply-To: <123466.patch.380d73c9c768@nixpkgs.nixlore.dev>
References: <123466@nixpkgs.nixlore.dev> <123466.patch.380d73c9c768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123466#discussion_r1320783837
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/swraid.nix b/nixos/modules/tasks/swraid.nix
> @@ -59,12 +67,10 @@ in {
>          $out/bin/mdadm --version
>        '';
>  
> -      extraFiles."/etc/mdadm.conf".source = pkgs.writeText "mdadm.conf" config.boot.swraid.mdadmConf;
> +      extraFiles."/etc/mdadm.conf" = mdadm_conf;

maybe because of this. `extraFiles."/etc/mdadm.conf".source = mdadm_conf.source;` could fix it.
