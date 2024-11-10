From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simpler, saner cross-compilation
Date: Sun, 10 Nov 2024 21:49:37 +0000
Message-ID: <227327.c2466948820@nixpkgs.nixlore.dev>
In-Reply-To: <227327@nixpkgs.nixlore.dev>
References: <227327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227327#issuecomment-2466948820
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> pkgs:
> 
> pkgs.stdenv.mkDerivation (self: {
>   # deps here is a "local" variable, not passed to builtins.mkDerivation
>   deps = {
>     inherit (pkgs.onBuild) cmake makeWrapper;
>     inherit (pkgs.onBuildForHost) gfortran;
>     inherit (pkgs.onHost) openssl;
>   };
>   inputs = with self.deps; [ cmake makeWrapper gfortran openssl ];
> })
> ```

This looks pretty good to me.

Possible limitation, but don't know how bad it is:
Some derivation may currently depend on a package `x` that has a tool and a library:
```nix
strictDeps = true;
nativeBuildInputs = [ x ];
buildInputs = [ x ];
```
and this would work, because the attributes like `nativeBuildInputs` accurately describe the role of the package.

I don't know if this would be good enough:

```
deps = {
  x_build = pkgs.onBuild.x;
  x_host = pkgs.onHost.x;
};
inputs = with deps; [ x_build x_host ];
```
when non-cross, we don't have the info to infer the intended role, because `x_build.stdenv == x_host.stdenv`.
Simply put, having only `inputs`, we lose `strictDeps`.
That's a significant regression, because it removes a little "forcing function" that makes non-cross package authors do the right thing.

So we'd have to bring back the `buildInputs`, `nativeBuildInputs` etc attributes, largely duplicating the same info in `deps`.

It seems that we have to choose two of {strictDeps, low boilerplate, no splicing}, but I hope I'm wrong.

It does make me wonder if splicing could be done right. The documentation is lacking and it seems underdeveloped. The other day I've tried to implement a `newScope` helper and failed. It seems that the splicing code is quite ad hoc, and we're actually missing some of the primitives that would make implementing a nicer `newScope` helper easy. Either that, or maybe I'm just overly optimistic.
