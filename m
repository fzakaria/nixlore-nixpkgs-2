From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mdadm monitor service
Date: Sun, 10 Sep 2023 14:53:05 +0000
Message-ID: <123466.rc1320784193@nixpkgs.nixlore.dev>
In-Reply-To: <123466.rc1320783837@nixpkgs.nixlore.dev>
References: <123466@nixpkgs.nixlore.dev> <123466.rc1320783837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123466#discussion_r1320784193
X-GitHub-Login: ctheune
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

It does. However, I can't figure out why and I would like to adjust the test so that it doesn't happen again, because we explicitly thought this would work and the tests and my live system agreed with me.

Even when I explicitly set `environment.etc."mdadm.conf".enable = true` the test doesn't break and I also do not even see why it should, as nothing iterates over the superfluous attributes.
