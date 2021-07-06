From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 300x regression in binutils `strip` performance
Date: Tue, 06 Jul 2021 17:46:34 +0000
Message-ID: <129467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129467
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that stripping an `.a` file now takes 300 seconds when on the last NixOS release it took 1 second.

* **Edit:** [Direct link to upstream bug I filed.](https://sourceware.org/bugzilla/show_bug.cgi?id=28058)

I noticed this in my [static-haskell-nix](https://github.com/nh2/static-haskell-nix/) project.

Example `.a` file:

* [`test.a.orig.gz`](https://github.com/NixOS/nixpkgs/files/6771250/test.a.orig.gz)

Note that `strip` modifies the `test.a` file, which is why it's called `test.a.orig` and we `cp` it from the original for each test.

#### NixOS 20.09: fast

```sh
% strip --version
GNU strip (GNU Binutils) 2.31.1

% cp test.a.orig test.a

% NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/359e6542e1d41eb18df55c82bdb08bf738fae2cf.tar.gz nix-shell -p binutils --run 'command time strip test.a'
0.59user 0.28system 0:00.88elapsed 98%CPU (0avgtext+0avgdata 175408maxresident)k
```

Takes 1 second.

#### NixOS 21.05: slow

```sh
% NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/21b696caf392ad6fa513caf3327d0aa0430ffb72.tar.gz nix-shell -p binutils --run 'strip --version'                                                                                                                
GNU strip (GNU Binutils) 2.35.1

% cp test.a.orig test.a

NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/21b696caf392ad6fa513caf3327d0aa0430ffb72.tar.gz nix-shell -p binutils --run 'command time strip test.a'
294.85user 0.34system 4:55.31elapsed 99%CPU (0avgtext+0avgdata 180188maxresident)k
```

Takes 5 minutes!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129467
