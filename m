From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timidity: fix cross
Date: Fri, 12 Nov 2021 17:02:16 +0000
Message-ID: <144091.rc748447028@nixpkgs.nixlore.dev>
In-Reply-To: <144091.patch.8daf69629cfd@nixpkgs.nixlore.dev>
References: <144091@nixpkgs.nixlore.dev> <144091.patch.8daf69629cfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144091#discussion_r748447028
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/timidity/default.nix b/pkgs/tools/misc/timidity/default.nix
> @@ -38,6 +49,13 @@ stdenv.mkDerivation rec {
>      sha256 = "0lsh9l8l5h46z0y8ybsjd4pf6c22n33jsjvapfv3rjlfnasnqw67";
>    };
>  
> +  preBuild = ''
> +    # calcnewt has to be built with the host compiler.
> +    ${buildPackages.stdenv.cc}/bin/cc -o timidity/calcnewt -lm timidity/calcnewt.c
> +    # Remove dependencies of calcnewt so it doesn't try to remake it.
> +    sed -i 's/^\(calcnewt\$(EXEEXT):\).*/\1/g' timidity/Makefile

The other dependencies are updated in the makefile itself?
