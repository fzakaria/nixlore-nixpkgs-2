From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: only set CC when cross-compiling
Date: Tue, 23 Jun 2020 19:20:51 +0000
Message-ID: <91347.rc444452969@nixpkgs.nixlore.dev>
In-Reply-To: <91347.patch.293e4ec0749d@nixpkgs.nixlore.dev>
References: <91347@nixpkgs.nixlore.dev> <91347.patch.293e4ec0749d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91347#discussion_r444452969
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.14.nix b/pkgs/development/compilers/go/1.14.nix
> @@ -163,16 +163,18 @@ stdenv.mkDerivation rec {
> [...]
>    # to be different from CC/CXX
> +  # We explicitely set it to the default case because we set CC further down.
> +  # The default values can be found in src/cmd/dist/build.go in the go source.
>    CC_FOR_TARGET = if (stdenv.buildPlatform != stdenv.targetPlatform) then
>        "${pkgsTargetTarget.stdenv.cc}/bin/${pkgsTargetTarget.stdenv.cc.targetPrefix}cc"
>      else
> -      null;
> +      if stdenv.isDarwin then "clang" else "gcc";

```suggestion
      if stdenv.cc.isClang then "clang" else "gcc";
```
