From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on Raspberry Pi 3 B
Date: Thu, 07 Apr 2022 20:43:38 +0000
Message-ID: <167181.c1092183488@nixpkgs.nixlore.dev>
In-Reply-To: <167181@nixpkgs.nixlore.dev>
References: <167181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167181#issuecomment-1092183488
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've attempted to `git bisect` nixpkgs on my raspberry, and this is my result. I've skipped all commits that tried to build a new kernel, and one commit that tried to build bintools and possibly quite a few more things. Not sure how useful this info is because I'm not sure that it is entirely deterministic, but hopefully, it will help

[bisect.log](https://github.com/NixOS/nixpkgs/files/8446355/bisect.log)

Possible first bad commits (the first one is the only non-skipped one, I think):
```
[3e14325191a9b17ea0d175beb4e6d161e54d3bb9] zlib: 1.2.11 -> 1.2.12 (security, CVE-2018-25032)
[439acd69876c3a7d270aaec2e7f73c54a73e799b] zlib: add patches to fix CVE-2018-25032
[0a58eebd8ec65ffdef2ce9562784123a73922052] mastodon: use correct GitHub Url
[e0e26f371fbeff59c8afd98b52b09b7b6df1948a] nixos/mastodon: preload libjemalloc.so
[0d9901fdd2769af7ac59e71368636783f0db70b8] mastodon: 3.4.6 -> 3.5.0
[2798497cb9e26cac2354fbf516f8e7d76ccf618e] mastodon: build nodejs modules with fetchYarnDeps
[4b44df718a8a6d44a85400247ee1d85762f06f7f] nixos/tests: add mastodon test
[0dfea8f976553ea3714aabd15890d01db94f1388] mastodon: add aarch64-linux platform
[3864fef7d7c9104e9c5dd7ba414d09e7c80dcb78] Merge pull request #166579 from NixOS/backport-162845-to-release-21.11
[7678aef363ffe8a3a24c2793d64bc909afc8b77b] oil-buku: improved syntax
[59a5293102d0cb24eab7489f2d9535a1cd98c978] Merge pull request #162262 from NixOS/backport-160192-to-release-21.11
[44580dcaa75fa83e937847c92ead28fbd34db9b1] Merge pull request #166464 from kini/backport-zoom-us-version-bumps
[eb01c16236ec4946834610417450ab77afc8a6ff] nixos/manual: Update copyright years, authors, and copyright
[a50cfca8dc339fbef38909b41e568436f3b2601c] Merge pull request #166314 from NixOS/backport-166300-to-release-21.11
[6c5e898737f02852f81e77d73a951ec8a30963e0] zoom-us: 5.9.3.1911 -> 5.9.6.2225
[caddf7d637b28fb6ce47ac3d40e4846d7ed41700] zoom-us: 5.9.1.1380 -> 5.9.3.1911
[37d8962c90e7b44a4ce72f3d0786261d8cd457e4] zoom-us: 5.8.6.739 -> 5.9.1.1380
[d702c802eea266061ee95cad59a8140ecf9b9b1b] zoom-us: 5.8.4.210 -> 5.8.6.739
[0d8dd60947c466bf8d3b94e7d47105aa80a80bd4] Merge pull request #166131 from NixOS/backport-166051-to-release-21.11
[e40677399e29de336f121a5639291aa1d0ff9aa6] linux: 5.4.187 -> 5.4.188
[f8b0f02e8a4c4e4d68a8162e17473f52a64db0a2] linux: 5.17 -> 5.17.1
[070876e9eb5d24fddaa58137f1554153c3786340] linux: 5.16.17 -> 5.16.18
[90bfd297e1b05201b804df1202d112e4f7b97b0c] linux: 5.15.31 -> 5.15.32
[93b5025e98786754bc28ea4881b36413a1e18797] linux: 5.10.108 -> 5.10.109
```
