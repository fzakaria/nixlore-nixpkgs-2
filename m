From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Fri, 28 Jan 2022 09:30:35 +0000
Message-ID: <157046.rc794337343@nixpkgs.nixlore.dev>
In-Reply-To: <157046.rc794049692@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.rc794049692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r794337343
X-GitHub-Login: kradalby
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

I have tried to read up on `DynamicUser`, and it _might_ be possible, but for the same reason as my `/etc` config linking and access to the socket, I am not sure if I can?
