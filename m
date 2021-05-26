From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 17:44:12 +0000
Message-ID: <124435.rc639987292@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc639839851@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc639839851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639987292
X-GitHub-Login: andir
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

`on-failure` is absolutely fine with me even thought I'd prefer if it fails loud and clear when it fails.

If services fail that is a bug that should be reported and `Restart=...` policies should IMHO only be set if that becomes an actual issue that is recurring.
