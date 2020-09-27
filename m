From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: update 0.38.1
Date: Sun, 27 Sep 2020 23:14:13 +0000
Message-ID: <98598.rc495629618@nixpkgs.nixlore.dev>
In-Reply-To: <98598.rc495623539@nixpkgs.nixlore.dev>
References: <98598@nixpkgs.nixlore.dev> <98598.rc495623539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98598#discussion_r495629618
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -1,85 +1,115 @@
> [...]
> +                  name = "release-1.8.1.tar.gz";
> +                };
> +              })
> +            ];
> +
> +  postUnpack = ''
> +    mkdir -p source/build/build_libs/gbenchmark-prefix/src
> +    tar -C source/build/build_libs/gbenchmark-prefix/src -zxvf "$ponygbenchmark"

I'm not 100% sure what you're referring to here.

Do you mean me manually untaring ponygbenchmark and specifying its location as ``` SOURCE_DIR gbenchmark-prefix/src/benchmark ``` in the patch?

fwiw, benchmark-prefix is deep in the build-tree, not relative to /nix anywhere...

The reason for that is that in the "Native Build Design" the untar & copy & running all happens in the ```make libs``` target which means I don't get the opportunity to patchShebangs before they're executed.

I originally tried patching the makefile target for libs to include the ```patchShebangs``` line but I couldn't get it to work.

Am I looking at the correct place for your suggestion?
