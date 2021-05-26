From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 16:02:40 +0000
Message-ID: <124435.rc639875033@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc639839851@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc639839851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639875033
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,168 @@
> [...]
> +          RestrictAddressFamilies = "AF_INET AF_INET6";
> +          RestrictNamespaces = true;
> +          RestrictRealtime = true;
> +          SystemCallArchitectures = "native";
> +          SystemCallFilter = "@system-service";
> +          StateDirectory = "matrix-conduit";
> +          ExecStart="${cfg.package}/bin/conduit";
> +          Restart="always";

Just as a general policy, definitely not specific to this software... gosh I hate when I'm called at 3AM because a service crashed and didn't automatically start back up.

I think @peterhoeg has had similar thoughts on this...
