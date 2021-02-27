From: "timclassic" <timclassic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 27 Feb 2021 17:37:04 +0000
Message-ID: <113244.rc584164560@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc584155489@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc584155489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r584164560
X-GitHub-Login: timclassic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
> @@ -0,0 +1,220 @@
> [...]
> +          serviceConfig.ExecStart = "${cfg.python}/bin/celery -A ${drv.pname}.webhooks worker --loglevel=info";
> +        };
> +      };
> +    };
> +
> +    services.sourcehut.settings = {
> +      # URL git.sr.ht is being served at (protocol://domain)
> +      "git.sr.ht".origin = mkDefault "http://git.sr.ht.local";

My goal was to point out that other services use ${cfg.originBase}, whereas git uses a static domain.

Easy HTTPS setup does sound nice.  My personal use case involves non-ACME certificates.  I haven't looked hard yet but I assume I'll be able to set that up easily with this module+nginx.

Also, thanks @tomberek for pushing this PR forward, and thanks to @eadwu for the initial work!
