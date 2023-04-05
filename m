From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 05 Apr 2023 22:46:46 +0000
Message-ID: <224881.rc1159097172@nixpkgs.nixlore.dev>
In-Reply-To: <224881.patch.3329340b9c57@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.patch.3329340b9c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1159097172
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,330 @@
> [...]
> +
> +    services.logrotate.settings.pihole-ftl = {
> +      enable = true;
> +      files = [ "/var/log/pihole/FTL.log" ];
> +    };
> +
> +    # Required by gravity script
> +    networking.hosts."127.0.0.1" = [ "pi.hole" ];

Should we try to patch this out? It's used [here](https://github.com/pi-hole/pi-hole/blob/master/advanced/Scripts/piholeLogFlush.sh) to check whether DNS resolution is available.
