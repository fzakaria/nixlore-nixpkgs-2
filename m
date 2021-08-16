From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.17.1 -> 1.17.2
Date: Mon, 16 Aug 2021 20:44:11 +0000
Message-ID: <133375.c899806058@nixpkgs.nixlore.dev>
In-Reply-To: <133375@nixpkgs.nixlore.dev>
References: <133375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133375#issuecomment-899806058
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be causing DNS issues on staging.
```
$ nix build -f . --no-link c-ares
warning: unable to download 'http://tarballs.nixos.org/sha256/4803c844ce20ce510ef0eb83f8ea41fa24ecaae9d280c468c582d2bb25b3913d': Couldn't resolve host name (6); retrying in 289 ms
warning: unable to download 'http://tarballs.nixos.org/sha256/4803c844ce20ce510ef0eb83f8ea41fa24ecaae9d280c468c582d2bb25b3913d': Couldn't resolve host name (6); retrying in 587 ms
warning: unable to download 'http://tarballs.nixos.org/sha256/4803c844ce20ce510ef0eb83f8ea41fa24ecaae9d280c468c582d2bb25b3913d': Couldn't resolve host name (6); retrying in 1401 ms
warning: unable to download 'http://tarballs.nixos.org/sha256/4803c844ce20ce510ef0eb83f8ea41fa24ecaae9d280c468c582d2bb25b3913d': Couldn't resolve host name (6); retrying in 2128 ms
warning: unable to download 'https://c-ares.haxx.se/download/c-ares-1.17.2.tar.gz': Couldn't resolve host name (6); retrying in 351 ms
warning: unable to download 'https://c-ares.haxx.se/download/c-ares-1.17.2.tar.gz': Couldn't resolve host name (6); retrying in 620 ms
warning: unable to download 'https://c-ares.haxx.se/download/c-ares-1.17.2.tar.gz': Couldn't resolve host name (6); retrying in 1018 ms
warning: unable to download 'https://c-ares.haxx.se/download/c-ares-1.17.2.tar.gz': Couldn't resolve host name (6); retrying in 2660 ms
builder for '/nix/store/a6vp8nwp14wl6vsvlbw7124pba93n58l-c-ares-1.17.2.tar.gz.drv' failed with exit code 1; last 1 log lines:
  error: unable to download 'https://c-ares.haxx.se/download/c-ares-1.17.2.tar.gz': Couldn't resolve host name (6)
cannot build derivation '/nix/store/8fl5kxahjyc7g6p9r4zhyrprizwznz06-c-ares-1.17.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/maha83w9hdziwrlflpakf9syjcpyngfk-nghttp2-1.43.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1awgj2jxyqnjpvnl338g1vh0b2r1vgdb-curl-7.76.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ga1s3j5f3fx09splb2ikiwbcvjms2c16-c-ares-1.17.2.tar.gz.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5kx968rlbn44r509vxj4b29d988n58r7-c-ares-1.17.2.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/5kx968rlbn44r509vxj4b29d988n58r7-c-ares-1.17.2.drv' failed
```
