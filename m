From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Thu, 27 Oct 2022 22:07:19 +0000
Message-ID: <197613.rc1007420549@nixpkgs.nixlore.dev>
In-Reply-To: <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1007420549
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/coder.nix b/nixos/modules/services/web-apps/coder.nix
> @@ -0,0 +1,150 @@
> [...]
> +        TimeoutStopSec = 90;
> +        ExecStart = "${cfg.package}/bin/coder server";
> +        User = cfg.user;
> +        Group = cfg.group;
> +      };
> +    };
> +
> +    users.groups.${cfg.group} = { };

You should conditionally provision the user and group, only if the default value is set. Like almost every other module.
