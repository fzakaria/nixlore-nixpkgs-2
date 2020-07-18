From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Sat, 18 Jul 2020 09:10:05 +0000
Message-ID: <91930.c660453883@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-660453883
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so after a long build, I got a working Julia derivation with these references:

```
/nix/store/y8n2b9nwjrgfx3kvi3vywvfib2cw5xa6-libunistring-0.9.10
/nix/store/fhg84pzckx2igmcsvg92x1wpvl1dmybf-libidn2-2.3.0
/nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30
/nix/store/858a98xy9lxm322wjgsw150clmi8zf2h-gfortran-9.3.0-lib
```

And this closure size:

```
/nix/store/d13gkgdl809rm2xdwscqjqhvhwpy47w2-julia-1.4.2	 298.1M
```

Which I must say it is satisfying. The question is, is this how we'd want it to be built? Using all of their dependencies and practically non of ours? Some of their dependencies are required to be patched, according to [their docs](https://github.com/JuliaLang/julia/blob/master/doc/build/build.md#build-dependencies) and they also specify that using the OS' libraries is not officially supported? Anyway I'd happy to get help on deciding this.
