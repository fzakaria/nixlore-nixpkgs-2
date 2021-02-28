From: "timclassic" <timclassic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sun, 28 Feb 2021 16:21:18 +0000
Message-ID: <113244.rc584321060@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc584155489@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc584155489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r584321060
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

I got meta, git, and man running last night.  Most of my troubles were self-imposed and not related to the contents of this PR :)  I plan to do more work over the next few days.  I’ll let you know how it goes.
