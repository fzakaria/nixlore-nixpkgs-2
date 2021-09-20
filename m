From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtbase: Enable parallel building
Date: Mon, 20 Sep 2021 21:03:41 +0000
Message-ID: <136493.c923306843@nixpkgs.nixlore.dev>
In-Reply-To: <136493@nixpkgs.nixlore.dev>
References: <136493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136493#issuecomment-923306843
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying my comment from here https://github.com/NixOS/nixpkgs/pull/126710#issuecomment-923272490

after parallel enabled
```
[artturin@nixos:~/nixpkgs]$ time nix build .#libsForQt5.qtbase --cores 100

warning: Git tree '/home/artturin/nixpkgs' is dirty
[1/0/1 built, 0.0 MiB DL] building qtbase-5.15.2 (buildPhase): g++ -c -pipe -O2 -fPIC -std=c++1z -fvisibility=hidden -fvisibility

real    5m33.720s
user    0m0.722s
sys     0m0.462s
```

before
```
[artturin@nixos:~/nixpkgs]$ time nix build .#libsForQt5.qtbase --cores 100
warning: Git tree '/home/artturin/nixpkgs' is dirty
[1/0/1 built] building qtbase-5.15.2 (buildPhase): g++ -c -include .pch/Qt5Widgets -pipe -O2 -std=c++1z -fvisibility=hidden -fvis

real    25m33.321s
user    0m0.476s
sys     0m0.396s
```
