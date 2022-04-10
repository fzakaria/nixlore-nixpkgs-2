From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: have powerpc64le use "ppc64le" to follow PEP600
Date: Sun, 10 Apr 2022 04:27:08 +0000
Message-ID: <168083.c1094173484@nixpkgs.nixlore.dev>
In-Reply-To: <168083@nixpkgs.nixlore.dev>
References: <168083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168083#issuecomment-1094173484
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The ultimate problem on PowerPC seems to be that in some situations the architecture is called ppc64le and on others it's called powerpc64le.

Yes, unfortunately that problem exists because so many software packages and linux distributions cook up their own naming scheme for architectures instead of simply using gcc/autoconf tuples.  You'll see `powerpc64le` because that's the name used by gcc/autoconf tuples.  gcc/binutils/autoconf are (still) the "first arrival" on any new architecture, so they have the most complete taxonomy by far.  It's also a very very stable taxonomy, except for one unfortunate case (32-bit x86 where we have the `i386`/`i486`/`i586`/`i686` mess).

Unfortunately Python does not follow the gcc/autoconf taxonomy.

> What do NixOS and Debian (and Fedora, if you can test it easily) print for python3 -c 'import sysconfig; print(sysconfig.get_config_var("EXT_SUFFIX"), sysconfig.get_platform())'?

I don't use NixOS, but I can answer for nixpkgs instead.

## sysconfig.get_platform()

My `nixpkgs` install just spits back `pythonHostPlatform` from `cpython/default.nix`.  It will say back to me whatever I put there.  Before this commit nixpkgs chose `pythonHostPlatform` to be `powerpc64le`, so it printed `linux-powerpc64le`.  After this commit, which changes `pythonHostPlatform` to `ppc64le`, I get:

```
$ nix-shell -p python3 --run "python3 -c 'import sysconfig; print(sysconfig.get_platform())'"
linux-ppc64le
```

Debian (bullseye, `python3_3.9.2-3`)

```
$ /usr/bin/python3 -c 'import sysconfig; print(sysconfig.get_platform())'
linux-ppc64le
```

> I understand the sentiment, but I'm pretty sure this will give you a Python which calls the architecture `powerpc64le` (and will say such when running the command above)

Nope.

## EXT_SUFFIX

I'm not sure what the relevance of this is; `EXT_SUFFIX` uses the gcc/autoconf taxonomy, not the Python taxonomy.

`EXT_SUFFIX` [is defined as](https://github.com/python/cpython/blob/dc14e33eff1df31f7c239a8785161db8849cae74/configure.ac#L5439) `.${SOABI}${SHLIB_SUFFIX}`, and `SOABI` [is defined to be](https://github.com/python/cpython/blob/dc14e33eff1df31f7c239a8785161db8849cae74/configure.ac#L5426) autoconf's `PLATFORM_TRIPLET` (which is actually a 5-tuple, not a 3-tuple), which is the gnu autoconf tuple for the platform.  That is, has always been, and always will be `powerpc64le-linux-gnuabi`.

Anyways:

```
$ nix-shell -p python3 --run "python3 -c 'import sysconfig; print(sysconfig.get_config_var(\"EXT_SUFFIX\"))'"
.cpython-39-powerpc64le-linux-gnu.so
```

Debian:

```
$ /usr/bin/python3 -c 'import sysconfig; print(sysconfig.get_config_var("EXT_SUFFIX"))'
.cpython-39-powerpc64le-linux-gnu.so
```

Again, a match.

It would be great if Python used autoconf tuples everywhere, but it clearly doesn't.  This is definitely not the only situation where `EXT_SUFFIX` is different from `sysconfig.get_platform()`.  `EXT_SUFFIX` gives you the gcc/autoconf tuple, while `sysconfig.get_platform()` uses Python's naming scheme.

## Future Hypotheticals

> I can look into creating this patch myself (and will be sure to test it on aarch64 if you create it), but it should be easy for you to check if simply patching `self.manylinux` to `False` [here](https://riverbankcomputing.com/hg/sip/file/tip/sipbuild/project.py#l342) fixes the build.

I'm testing this now, but the build will need to run overnight.  If this works, I'm perfectly happy with it being merged instead of my PR.  However if it doesn't work, and this PR is the only known fix that gets PyQt (and everything downstream of it) building again, I don't think it's appropriate to blockade it and leave powerpc (only) broken while we wait some indeterminate amount of time for some better solution to materialize.
