From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Sat, 02 Sep 2023 09:14:45 +0000
Message-ID: <252790.rc1313789108@nixpkgs.nixlore.dev>
In-Reply-To: <252790.rc1313590949@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev> <252790.rc1313590949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1313789108
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gns3.nix b/nixos/modules/services/networking/gns3.nix
> @@ -0,0 +1,261 @@
> [...]
> +        user = lib.mkOption {
> +          type = lib.types.nullOr lib.types.str;
> +          default = null;
> +          example = "gns3";
> +          description = lib.mdDoc ''Username used to access the GNS3 server.'';
> +        };
> +
> +        password = lib.mkOption {

At the moment, I have no idea how to do this properly.

GNS3 Server doesn't provide any environment or configuration variables to set the path to a secret password file (to avoid storing it into the Nix store).

Maybe I can try to do that using a preStart entry in the SystemD unit, and modifying a copy of the GNS3 server configuration file dynamically with the password when the service starts.

I'm looking into how to do it this weekend.
