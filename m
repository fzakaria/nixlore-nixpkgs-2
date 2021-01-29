From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: init at 0.1.4
Date: Fri, 29 Jan 2021 16:56:31 +0000
Message-ID: <111151.rc566959696@nixpkgs.nixlore.dev>
In-Reply-To: <111151.rc566954839@nixpkgs.nixlore.dev>
References: <111151@nixpkgs.nixlore.dev> <111151.rc566954839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111151#discussion_r566959696
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/boundary/default.nix b/pkgs/tools/networking/boundary/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  src = fetchsrc {
> +    x86_64-linux = "14f4mc5l04ammszvcq7dv8a6pvdz13k5y6r226lqs72lfyxi5kc7";
> +    aarch64-linux = "1blzn42birpq2pbqz63ffzd0p2xcgrgmg2q6jmmabfjzmp0z7ax2";
> +    x86_64-darwin = "03w1c3p45nz1h3cf705d3n15c4rxsf1r448lcqkxaarsicxs32gw";
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" ];

`doCheck = false;` and `doBuild = false;` don't actually do anything
This was the only method I saw in the shell script https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh


`doCheck = false; doBuild = false; doPatch = false;`:

```
λ nix-build -A boundary
this derivation will be built:
  /nix/store/6v4gci5dvb8557gsqh8ws8md76i4yf7g-boundary-0.1.4.drv
building '/nix/store/6v4gci5dvb8557gsqh8ws8md76i4yf7g-boundary-0.1.4.drv'...
unpacking sources
Archive:  /nix/store/nxn230ymbl3xpi2vb0bblpbjia5yk490-boundary_0.1.4_linux_amd64.zip
  inflating: boundary
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6fnk449a7hg7454jihi3hlqpada4v0b9-boundary-0.1.4
shrinking /nix/store/6fnk449a7hg7454jihi3hlqpada4v0b9-boundary-0.1.4/bin/boundary
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
strip is /nix/store/wcz8lsibkw2nikdb0bjl22p75lfwahzr-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6fnk449a7hg7454jihi3hlqpada4v0b9-boundary-0.1.4/bin
patching script interpreter paths in /nix/store/6fnk449a7hg7454jihi3hlqpada4v0b9-boundary-0.1.4
checking for references to /build/ in /nix/store/6fnk449a7hg7454jihi3hlqpada4v0b9-boundary-0.1.4...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
/nix/store/6fnk449a7hg7454jihi3hlqpada4v0b9-boundary-0.1.4
```

`phases = [ "unpackPhase" "installPhase" ];`:

```
λ nix-build -A boundary
this derivation will be built:
  /nix/store/km1p7pg2sfvl7pd5i3qmwq0658hhmh20-boundary-0.1.4.drv
building '/nix/store/km1p7pg2sfvl7pd5i3qmwq0658hhmh20-boundary-0.1.4.drv'...
unpacking sources
Archive:  /nix/store/nxn230ymbl3xpi2vb0bblpbjia5yk490-boundary_0.1.4_linux_amd64.zip
  inflating: boundary
installing
/nix/store/p9nc9cxcc3if5cc5cr5kxhvqf9mqvrvn-boundary-0.1.4
```
