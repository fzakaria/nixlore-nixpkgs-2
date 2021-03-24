From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: init at 2.1.1
Date: Wed, 24 Mar 2021 18:52:39 +0000
Message-ID: <117447.rc600778734@nixpkgs.nixlore.dev>
In-Reply-To: <117447.patch.87070c714369@nixpkgs.nixlore.dev>
References: <117447@nixpkgs.nixlore.dev> <117447.patch.87070c714369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117447#discussion_r600778734
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/koka/default.nix b/pkgs/development/compilers/koka/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +  executableToolDepends = [ alex makeWrapper ];
> +  postInstall = ''
> +    mkdir -p $out/share/koka/v${version}
> +    cp -a lib $out/share/koka/v${version}
> +    cp -a contrib $out/share/koka/v${version}
> +    cp -a kklib $out/share/koka/v${version}
> +    wrapProgram "$out/bin/koka" \

Okay, so `stdenv.cc` is wrong, since it isn't suitable for cross, my bad. We want a C compiler for the buildPlatform and not take the C compiler of the hostPlatform.

Also for koka to properly pick up on the C compiler, we need to `--set CC` in `wrapProgram` which is actually kind of neat.

OTOH statically setting a C compiler may not the best idea since users may want to choose different ones, for example by setting `CC`?? Easiest would probably to statically take `gcc` as an input, I'm not sure.
