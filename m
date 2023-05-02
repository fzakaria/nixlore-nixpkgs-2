From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xivauncher
Date: Tue, 02 May 2023 20:28:08 +0000
Message-ID: <229476.c1532105695@nixpkgs.nixlore.dev>
In-Reply-To: <229476@nixpkgs.nixlore.dev>
References: <229476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229476#issuecomment-1532105695
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

don't worry too much, fwiw, I found a faster way to test (`xivlauncher.passthru.nuget-source` has substantially fewer inputs but still exposes the build problem)

on cc5ea7e, mono fails to build:

```
error: builder for '/nix/store/8r8xam5f9znxc0nm1h8bl4y6hgkfw9qg-mono-6.12.0.182.drv' failed with exit code 2;
       last 20 log lines:
       > cd /build/mono-6.12.0.182/mcs && make --no-print-directory -s NO_DIR_CHECK=1 PROFILES='binary_reference_assemblies net_4_x xbuild_12 xbuild_14              ' CC='gcc' all-profiles
       > mkdir -p -- build/deps
       > /nix/store/5jlqnj59y7pdfl64fs1r2vbmrrrasgh9-bash-5.2-p15/bin/bash: line 1: mono: command not found
       > make[6]: *** [build/profiles/build.make:134: build/deps/basic-profile-check.exe] Error 127
       > *** The runtime 'mono' doesn't appear to be usable.
       > *** Trying the 'monolite-linux/1A5E0066-58DC-428A-B21C-0AD6CDAE2789' directory.
       > make[8]: *** [build/profiles/build.make:134: build/deps/basic-profile-check.exe] Segmentation fault (core dumped)
       > *** The contents of your 'monolite-linux/1A5E0066-58DC-428A-B21C-0AD6CDAE2789' directory may be out-of-date
       > *** You may want to try 'make get-monolite-latest'
       > make[8]: *** [build/profiles/build.make:117: do-profile-check-monolite] Error 1
       > make[7]: *** [build/profiles/build.make:93: do-profile-check] Error 2
       > make[6]: *** [build/profiles/build.make:129: do-profile-check-monolite] Error 2
       > make[5]: *** [build/profiles/build.make:93: do-profile-check] Error 2
       > make[4]: *** [Makefile:58: profile-do--build--all] Error 2
       > make[3]: *** [Makefile:54: profiles-do--all] Error 2
       > make[2]: *** [Makefile:709: all-mcs] Error 2
       > make[2]: Leaving directory '/build/mono-6.12.0.182/runtime'
       > make[1]: *** [Makefile:602: all-recursive] Error 1
       > make[1]: Leaving directory '/build/mono-6.12.0.182'
       > make: *** [Makefile:530: all] Error 2
       For full logs, run 'nix log /nix/store/8r8xam5f9znxc0nm1h8bl4y6hgkfw9qg-mono-6.12.0.182.drv'.
```

b2f87d7 is bad. 69db871 can't build mono. now building da2aa5a.
