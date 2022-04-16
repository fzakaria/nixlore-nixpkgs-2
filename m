From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mastodon-init-db.service fails with glibc 2.34
Date: Sat, 16 Apr 2022 10:57:05 +0000
Message-ID: <167433.c1100637794@nixpkgs.nixlore.dev>
In-Reply-To: <167433@nixpkgs.nixlore.dev>
References: <167433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167433#issuecomment-1100637794
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was exactly the error message I got when I LD_PRELOADed the release-21.11 jemalloc package on a binary that was compiled against glibc 2.34.

```
hass[5530]: /nix/store/30j23057fqnnc1p4jqmq73p0gxgn0frq-bash-5.1-p16/bin/bash: symbol lookup error: /nix/store/g02b1lpbddhymmcjb923kf0l7s9nww58-glibc-2.33-123/lib/libpthread.so.0: undefined symbol: __libc_siglongjmp, version GLIBC_PRIVATE
```

Updating to the unstable jemalloc package I got

```
home-assistant-pre-start[44471]: /nix/store/00z6kxv40m8aq9rpf1g1sfgn9mfjvhzd-bash-5.1-p8/bin/bash: /nix/store/g02b1lpbddhymmcjb923kf0l7s9nww58-glibc-2.33-123/lib/libc.so.6: version GLIBC_2.34' not found (required by /nix/store/jh49s9hvd8g2jwpkgm3wdjcn40y86lls-jemalloc-5.2.1/lib/libjemalloc.so)
home-assistant-pre-start[44471]: /nix/store/00z6kxv40m8aq9rpf1g1sfgn9mfjvhzd-bash-5.1-p8/bin/bash: /nix/store/g02b1lpbddhymmcjb923kf0l7s9nww58-glibc-2.33-123/lib/libc.so.6: version GLIBC_2.34' not found (required by /nix/store/khg2yz8aklbagx09h878a6c5vz94b9p0-gcc-10.3.0-lib/lib/libstdc++.so.6)
```

So I dropped jemalloc entirely for home-assistant (which I overlay from master), and now it's back working.
