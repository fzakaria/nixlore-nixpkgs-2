From: "jboynyc" <jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimacy: init at 0.6.2
Date: Wed, 25 Jan 2023 10:52:05 +0000
Message-ID: <212255.rc1086484637@nixpkgs.nixlore.dev>
In-Reply-To: <212255.rc1084919144@nixpkgs.nixlore.dev>
References: <212255@nixpkgs.nixlore.dev> <212255.rc1084919144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212255#discussion_r1086484637
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/minimacy/default.nix b/pkgs/development/compilers/minimacy/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  NIX_CFLAGS_COMPILE = "-Wno-unused-result";
> +
> +  patchPhase = lib.optional stdenv.isDarwin
> +    ''
> +      substituteInPlace ./macos/cmdline/makefile \
> +        --replace gcc cc

Thanks. I pushed a new version that adds `CC=${stdenv.cc.targetPrefix}cc` as a flag to make instead of running a patchPhase for darwin. I am just trying to get around the [hardcoded](https://github.com/ambermind/minimacy/blob/master/macos/cmdline/makefile#L2) default from upstream so I don't have to pull in an alternate stdenv for darwin.
