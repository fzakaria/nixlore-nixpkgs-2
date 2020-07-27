From: "Church-" <Church-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Teleport SSH/PKI Cluster Module: Init
Date: Mon, 27 Jul 2020 23:32:31 +0000
Message-ID: <93836.rc461228952@nixpkgs.nixlore.dev>
In-Reply-To: <93836.rc460574314@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev> <93836.rc460574314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836#discussion_r461228952
X-GitHub-Login: Church-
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

Ah my apologies, to be clear what I actually meant, was what you implied. Having sub services as attr sets that can be written to the yaml config file.

Rather then just encoding a flat yaml file directly in your nix expression when you enable this service.

Have some scaffolding in place now, and planning to commit the meat of it tomorrow afternoon once I'm off work.
Seems to be working so far from what I have.
