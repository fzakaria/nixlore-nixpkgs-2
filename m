From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Teleport SSH/PKI Cluster Module: Init
Date: Sun, 26 Jul 2020 21:14:40 +0000
Message-ID: <93836.rc460574314@nixpkgs.nixlore.dev>
In-Reply-To: <93836.patch.19ba970732e3@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev> <93836.patch.19ba970732e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836#discussion_r460574314
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,76 @@
> [...]
> +      dataDir = mkOption {
> +        type = types.path;
> +        default = "/var/lib/teleport/";
> +        description = ''
> +          Directory to store Teleport Service data.
> +        '';
> +      };
> +      configText = mkOption {

Having a single `settings` option to represent this file might be worth looking into and match upstream more closely. What were aiming for by splitting this file into multiple? I'm not familiar with this program so don't know the pros and cons of doing so.
