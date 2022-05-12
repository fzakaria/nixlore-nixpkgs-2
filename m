From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird-lg : add package and create service
Date: Thu, 12 May 2022 02:14:46 +0000
Message-ID: <153481.rc870890767@nixpkgs.nixlore.dev>
In-Reply-To: <153481.patch.0f63bd3ba84c@nixpkgs.nixlore.dev>
References: <153481@nixpkgs.nixlore.dev> <153481.patch.0f63bd3ba84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153481#discussion_r870890767
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird-lg.nix b/nixos/modules/services/networking/bird-lg.nix
> @@ -0,0 +1,269 @@
> [...]
> +          --listen ${cfg.proxy.listenAddress} \
> +          --traceroute_bin ${cfg.proxy.traceroute.binary}
> +          --traceroute_raw ${boolToString cfg.proxy.traceroute.rawOutput}
> +          ${cfg.proxy.extraArgs}
> +        '';
> +      };
> +    };
> +    users = {

You need to make this conditional or every single NixOS user will get this user and group.
