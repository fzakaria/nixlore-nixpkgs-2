From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: update 0.38.1
Date: Sun, 27 Sep 2020 23:22:54 +0000
Message-ID: <98598.rc495630433@nixpkgs.nixlore.dev>
In-Reply-To: <98598.rc495623539@nixpkgs.nixlore.dev>
References: <98598@nixpkgs.nixlore.dev> <98598.rc495623539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98598#discussion_r495630433
X-GitHub-Login: veprbl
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

@redvers You need to patch shebangs. Got it. Then, you are right, unpacking manually is the simplest way to go. The `patchShebangs` is a shell function defined by stdenv, not a command, so you can't use it from the build scripts.
