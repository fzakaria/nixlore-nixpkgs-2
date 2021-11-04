From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Thu, 04 Nov 2021 15:50:38 +0000
Message-ID: <141650.rc742971653@nixpkgs.nixlore.dev>
In-Reply-To: <141650.rc739113785@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.rc739113785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r742971653
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/agate.nix b/nixos/modules/services/web-servers/agate.nix
> @@ -0,0 +1,122 @@
> [...]
> +            cfg.extraCommandLine
> +          ])}";
> +          Restart = "always";
> +          RestartSec = "5s";
> +          User = "agate";
> +          Group = "agate";
> +          NoNewPrivileges = true;
> +          LimitNOFILE = 65536;

that is a bit high. does gemini have many long-lived connections? if not this probably isn't necessary
