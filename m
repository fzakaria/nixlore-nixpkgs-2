From: "mpoquet" <mpoquet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simgrid: 3.28 -> 3.29 + python + clean
Date: Wed, 17 Nov 2021 17:52:00 +0000
Message-ID: <141040.rc751491301@nixpkgs.nixlore.dev>
In-Reply-To: <141040.rc725845805@nixpkgs.nixlore.dev>
References: <141040@nixpkgs.nixlore.dev> <141040.rc725845805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141040#discussion_r751491301
X-GitHub-Login: mpoquet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
> @@ -75,27 +56,28 @@ stdenv.mkDerivation rec {
> [...]
> +    "-Denable_lto=${optionOnOff optimize}"
>    ];
> -
>    makeFlags = optional debug "VERBOSE=1";
>  
> -  # Some Perl scripts are called to generate test during build which
> -  # is before the fixupPhase, so do this manualy here:
> +  # needed to ensure correct perl dependency in outputs

I updated the comment and made it simpler. Calling `patchShebangs` is no longer needed at build/test time, so I moved the call to the fixupPhase to just fix the generated output scripts.
