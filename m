From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 16:13:21 +0000
Message-ID: <124435.rc639883688@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc639839851@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc639839851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639883688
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

A bit more from my point of view. Server software is generally meant to run. Often functional uptime is the most important metric. No, not the only unpretentious metric, but usually the most important. I want to know when services have crashed, but this is what I use monitoring solutions for. You can use some full blown monitoring solution and get loads of useful data, or you can go as simple as using the `OnFailure` mechanism of `systemd`.

There isn't a universal right or wrong answer here, but I thought I would share my opinion on the topic because it has come up a few times.
