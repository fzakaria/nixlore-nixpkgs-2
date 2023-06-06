From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lammps: stable_29Oct2020 -> 23Jun2022_update4
Date: Tue, 06 Jun 2023 18:51:32 +0000
Message-ID: <235853.rc1220152569@nixpkgs.nixlore.dev>
In-Reply-To: <235853.rc1216528506@nixpkgs.nixlore.dev>
References: <235853@nixpkgs.nixlore.dev> <235853.rc1216528506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235853#discussion_r1220152569
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
> @@ -1,54 +1,76 @@
> [...]
> +  REPLICA = true;
> +  RIGID = true;
> +  SHOCK = true;
> +  ML-SNAP = true;
> +  SRD = true;
> +  REAXFF = true;
> +}
>  }:

> This wasn't there before, but I'll add it.

Just to give some context here: it is not consistently implement everywhere as the problem with LP64/ILP64 in Fortran is often overlooked, but I hope to get this step-by-step in more places.

> Allow me to put that in meta.broken instead of straight at the top, since I've heard often complaints that this may block evaluation too aggressively.

OK, that is a valid solution. In standard nixpkgs this should not be a problem though, as one needs to override this explicitly
 (see https://nixos.org/manual/nixpkgs/stable/#sec-overlays-alternatives-blas-lapack).
