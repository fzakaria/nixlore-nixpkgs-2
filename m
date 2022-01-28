From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Fri, 28 Jan 2022 12:02:44 +0000
Message-ID: <157046.rc794445739@nixpkgs.nixlore.dev>
In-Reply-To: <157046.rc794049692@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.rc794049692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r794445739
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,486 @@
> [...]
> +
> +          # Hardening options
> +
> +          RuntimeDirectory = mkIf (cfg.runDir == "/run/headscale") "headscale";
> +          # Allow headscale group access so users can be added and use the CLI.
> +          RuntimeDirectoryMode = "0770";
> +
> +          StateDirectory = cfg.dataDir;

Maybe I'll poke at `DynamicUser` if I have some free time.
