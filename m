From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discussion about PIE and golang
Date: Sun, 22 Jan 2023 14:40:23 +0000
Message-ID: <211951.c1399507216@nixpkgs.nixlore.dev>
In-Reply-To: <211951@nixpkgs.nixlore.dev>
References: <211951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211951#issuecomment-1399507216
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### On PIE in general

It is enabled by default for musl, because it can be. We generally want this hardening option, just that nobody ever got it working in nixpkgs with glibc. I tried to enable it in the glibc package set, but it fails early on.

> A quick grep through the repo shows that it's disabled in quite a few places

I wouldn't say that.
It is mostly explicitly disabled for the build of build tools like gcc, ghc, binutils. Otherwise it is enabled for almost all packages.

```
[yuka@m1:~/proj/nixpkgs]$ rg -i "disable.*pie" | wc -l
40

[yuka@m1:~/proj/nixpkgs]$ rg -i "disable.*pie" | grep gcc | wc -l
10

[yuka@m1:~/proj/nixpkgs]$ rg -i "disable.*pie" | grep ghc | wc -l
17

[yuka@m1:~/proj/nixpkgs]$ 
```

So 13 occurrences left that are not in gcc or ghc.

Other distros, which have figured out how to make it work with glibc, have enabled it by default.
Quote from wikipedia: Beginning with Fedora 23, Fedora maintainers decided to build packages with PIE enabled as the default. Ubuntu 17.10 has PIE enabled by default across all architectures. Gentoo's new profiles now support PIE by default. Around July 2017, Debian enabled PIE by default.

### On go and PIE

The issue is specific to go, because go itself produces either PIE or non-PIE code and this has to match with what the linker does (which is controlled by NIX_HARDENING_ENABLE env variables through the wrapper), otherwise we get faulty binaries.
The question is do we want to have PIE for golang builds _always_ disabled, even if it is supported in nixpkgs on that system? Or do we want to explicitly enable PIE in golang builds when available? By default it will always be disabled in the go compiler (default buildmode=exe is non-PIE), and we don't have a mechanism to enable it yet.

I also found [this commit](https://github.com/golang/go/commit/53aec79ce05cd5eff1c8f5576b553d3c429227c3) in upstream Go, which is supposed to prevent the mismatch of go producing non-PIE code and it getting linked into a faulty PIE binary by the external linker, by passing `no-pie` to the linker. Probably this doesn't work because of how PIE is enabled in stdenv via the wrappers. But I think this is not necessarily something we have to fix, the way that CC wrapper and hardening flags work in nixpkgs it is expected that the CC wrapper overrides flags that the build system passes(?)

Also in my opinion it would be good if buildGoModule would also have PIE enabled when the environment supports it, which would definitely require explicitly enabling the flag for the go compiler by setting `buildmode=pie`.
Alpine used to have a patch that changes the default build mode, but now passes `-buildmode=pie` via the GOFLAGS environment variable in their global build environment: https://github.com/alpinelinux/abuild/blob/master/abuild.conf#L5
