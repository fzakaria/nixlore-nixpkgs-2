From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 29 Mar 2024 12:56:53 +0000
Message-ID: <247118.rc1544473728@nixpkgs.nixlore.dev>
In-Reply-To: <247118.patch.6d91c95fce27@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.patch.6d91c95fce27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1544473728
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix
> @@ -0,0 +1,428 @@
> [...]
> +            #
> +            "--idp-sign-key-refresh-enabled"
> +            # Domain for internal resolution
> +            "--single-account-mode-domain"
> +            cfg.singleAccountModeDomain
> +          ]
> +          ++ (optional cfg.disableAnonymousMetrics "--disable-anonymous-metrics")
> +          ++ (optional cfg.disableSingleAccountMode "--disable-single-account-mode")

We might want to add an `extraCommandLineOptions` to enable users to give more options we might have forgotten.
