From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 19:39:15 +0000
Message-ID: <124435.rc640067993@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc639839851@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc639839851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r640067993
X-GitHub-Login: piegamesde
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

Failures need not necessarily be caused by a bug. For example, temporarily running out of resources may be. I find simply restarting the application acceptable, if it gracefully supports it. And I wouldn't necessarily consider it a bug in the code.
