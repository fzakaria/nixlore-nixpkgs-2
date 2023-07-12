From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 12 Jul 2023 21:28:52 +0000
Message-ID: <224881.rc1261742685@nixpkgs.nixlore.dev>
In-Reply-To: <224881.rc1257502265@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.rc1257502265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1261742685
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,344 @@
> [...]
> +      group = cfg.group;
> +      mode = "444";
> +    };
> +
> +    environment.etc."pihole/pihole-FTL.conf" = {
> +      source = ftlConf;
> +      user = cfg.user;
> +      group = cfg.group;

`setupVars.conf` can contain a password (hash), so I'll update it to be not world-readable. `pihole-FTL.conf` doesn't have anything sensitive as far as I can tell, but I also don't see a reason to leave it world-readable so I'll update that too.
