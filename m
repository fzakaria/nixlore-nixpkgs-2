From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: BindMount certificate paths
Date: Fri, 10 Jul 2026 18:43:52 +0000
Message-ID: <206719.rc3561241598@nixpkgs.nixlore.dev>
In-Reply-To: <206719.patch.48d18cddc46c@nixpkgs.nixlore.dev>
References: <206719@nixpkgs.nixlore.dev> <206719.patch.48d18cddc46c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206719#discussion_r3561241598
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -216,22 +228,28 @@ in
> [...]
> -        PrivateNetwork = false;
> -        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
> -        TemporaryFileSystem = "/:ro";
> -      };
> +          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
> +          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
> +          # This would otherwise override the CAP_NET_BIND_SERVICE capability.
> +          PrivateUsers = lib.mkForce false;

Can we at least use `mkOverride 51` instead? This makes it unnecessarily hard to override.
