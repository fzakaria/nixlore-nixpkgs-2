From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Thu, 06 Oct 2022 23:27:19 +0000
Message-ID: <192548.rc989555650@nixpkgs.nixlore.dev>
In-Reply-To: <192548.patch.41b59d27e484@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.patch.41b59d27e484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r989555650
X-GitHub-Login: fingolfin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/env-locations.nix b/pkgs/applications/science/math/sage/env-locations.nix
> @@ -35,7 +35,7 @@ writeTextFile rec {
>      export GRAPHS_DATA_DIR='${graphs}/share/graphs'
>      export ELLCURVE_DATA_DIR='${elliptic_curves}/share/ellcurves'
>      export POLYTOPE_DATA_DIR='${polytopes_db}/share/reflexive_polytopes'
> -    export GAP_ROOT_DIR='${gap}/share/gap/build-dir'
> +    export GAP_ROOT_DIR='${gap}/share/gap'

I am not sure in which sense this is the "GAP_ROOT_DIR", so the following may be totally off, but: The GAP root directory for building packages is `PREFIX/lib/gap`, as it contains `sysinfo.gap`. It is in `lib` and not `share` because thatfile contains architecture dependent information, in form of the `GAParch` entry.

Which of course in itself may be undesirable for you, as it might reveal data about the build machine?  One way to deal with that is to override it with a "generic" value, by adding `ARCH=something` to the `configure` arguments.
