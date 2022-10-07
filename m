From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 07 Oct 2022 15:14:51 +0000
Message-ID: <192548.rc990199074@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc989555650@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc989555650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r990199074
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

Aha! OK, yeah the library files are in `share/gap`. So if that's what it is used for, then it is probably OK. Though the need for this could also be avoided by `#define`ing `SYS_DEFAULT_PATHS` suitable -- that's how the Fedora package does it. It would also be taken care of "automatically" with my proposal at https://github.com/gap-system/gap/issues/5096
