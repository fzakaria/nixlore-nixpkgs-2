From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: only set CC when cross-compiling
Date: Wed, 24 Jun 2020 06:18:38 +0000
Message-ID: <91347.rc444668144@nixpkgs.nixlore.dev>
In-Reply-To: <91347.rc444452656@nixpkgs.nixlore.dev>
References: <91347@nixpkgs.nixlore.dev> <91347.rc444452656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91347#discussion_r444668144
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.13.nix b/pkgs/development/compilers/go/1.13.nix
> @@ -156,16 +156,18 @@ stdenv.mkDerivation rec {
> [...]
>    # to be different from CC/CXX
> +  # We explicitely set it to the default case because we set CC further down.
> +  # The default values can be found in src/cmd/dist/build.go in the go source.
>    CC_FOR_TARGET = if (stdenv.buildPlatform != stdenv.targetPlatform) then
>        "${pkgsTargetTarget.stdenv.cc}/bin/${pkgsTargetTarget.stdenv.cc.targetPrefix}cc"
>      else
> -      null;
> +      if stdenv.isDarwin then "clang" else "gcc";

I'm going off the Go default found here: https://github.com/golang/go/blob/9f33108dfa22946622a8a78b5cd3f64cd3e455dd/src/cmd/dist/build.go#L206-L209
