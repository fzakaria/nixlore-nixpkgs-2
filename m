From: "mpoquet" <mpoquet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simgrid: 3.28 -> 3.29 + python + clean
Date: Wed, 17 Nov 2021 17:53:10 +0000
Message-ID: <141040.rc751492407@nixpkgs.nixlore.dev>
In-Reply-To: <141040.rc726217201@nixpkgs.nixlore.dev>
References: <141040@nixpkgs.nixlore.dev> <141040.rc726217201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141040#discussion_r751492407
X-GitHub-Login: mpoquet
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

I only patched the script files in `$out`, as doing the patch before build/test is no longer needed. I therefore moved the call to `patchShebangs` to the fixup phase.
