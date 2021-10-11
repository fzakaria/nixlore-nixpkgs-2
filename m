From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simgrid: 3.28 -> 3.29 + python + clean
Date: Mon, 11 Oct 2021 15:25:29 +0000
Message-ID: <141040.rc726217201@nixpkgs.nixlore.dev>
In-Reply-To: <141040.patch.02c1160b7056@nixpkgs.nixlore.dev>
References: <141040@nixpkgs.nixlore.dev> <141040.patch.02c1160b7056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141040#discussion_r726217201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
> @@ -75,27 +56,28 @@ stdenv.mkDerivation rec {
> [...]
> -
>    makeFlags = optional debug "VERBOSE=1";
>  
> -  # Some Perl scripts are called to generate test during build which
> -  # is before the fixupPhase, so do this manualy here:
> +  # needed to ensure correct perl dependency in outputs
>    preBuild = ''
>      patchShebangs ..

Please only patch the files that are necessary.
