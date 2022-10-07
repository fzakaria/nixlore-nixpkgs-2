From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 07 Oct 2022 15:05:02 +0000
Message-ID: <192548.rc990190072@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc989555650@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc989555650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r990190072
X-GitHub-Login: collares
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

That's a good point, I am also unsure about this. AFAICT [from the Sage source](https://github.com/sagemath/sage/blob/develop/src/sage/libs/gap/util.pyx#L247), `-l GAP_ROOT_DIR` is passed as part of argv to `GAP_Initialize`. Again AFAICT, that's the only use when Sage is using libgap, and I don't think this is used when Sage communicates with GAP via pexpect.
