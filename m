From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 16:19:34 +0000
Message-ID: <124435.rc639888646@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc639841057@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc639841057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639888646
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,168 @@
> [...]
> +              type = types.listOf types.str;
> +              default = [ "matrix.org" ];
> +              description = "Servers trusted with signing server keys.";
> +            };
> +
> +            global.address = mkOption {
> +              type = types.str;
> +              default = "127.0.0.1";

Upstream defaults... Also some upstream complexities: conduit **needs** to have the address in the form of `::1`, nginx needs to have the address as part of an URL as `[::1]` for proxying. Is there some library function that can transform one representation in the other without affecting hostnames or ipv4?
