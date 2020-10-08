From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Thu, 08 Oct 2020 16:10:56 +0000
Message-ID: <99956.c705673129@nixpkgs.nixlore.dev>
In-Reply-To: <99956@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#issuecomment-705673129
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jorsn do you think that can be incorporated into `libsForQt5.callPackage`?

It takes too much time, and I think you cannot probably optimize it sucht that this gets neglectible:

~~~
$ time nix eval --impure --expr 'with import ./. {}; import ./dep-ver-consistent.nix lib false 1 "qtbase" carla'      
trace: x.pkg.version == 5.15.0 != 5.14.2 == dep0.pkg.version
  where
    dep0.parent.outPath == /nix/store/xmgiwrnglzmkyyz2ccg54jjsswjhayzd-carla-2.1.1
    dep0.pkg.outPath == /nix/store/vm9m827nfcnlf97y53bn65zaadw8pasp-qtbase-5.14.2-dev
    x.parent.outPath == /nix/store/7414sivcqpizf81pjrj99qbib9wx50kk-python3.8-PyQt5-5.15.1-dev
    x.pkg.outPath == /nix/store/njywy8s62w93ymr822sc9cl03nv72q7r-qtbase-5.15.0-dev

false
nix eval --impure --expr   1.21s user 0.19s system 84% cpu 1.650 total
~~~
*(this does not use the current state of the branch)*

But it could be an optional check.

My function is not really optimized: It checks packages whenever they occur, so it also checks duplicates doubly. This shoudln't be a big problem if one checks shallowly, and depth 1 is sufficient if pyqt5 using another qt version is a direct dependency.
