From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt-5: add buildPackages.stdenv.cc to nativeBuildInputs
Date: Fri, 10 Mar 2023 06:29:08 +0000
Message-ID: <220310.c1463337004@nixpkgs.nixlore.dev>
In-Reply-To: <220310@nixpkgs.nixlore.dev>
References: <220310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220310#issuecomment-1463337004
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> qmake/Makefile (which is generated) has the wrong CC and CXX variables (non prefixed binaries)

Is that wrong? `qmake` runs on the `buildPlatform` (counterintuitively).

In theory in order to fit nixpkgs way of thinking, `qmake` ought to be in its own derivation separate from `qtbase`.  But that would be a pretty huge undertaking for a library that is no longer actively developed upstream...

Edit: or we could think of `qmake` as being a compiler, and give it a `targetPlatform` (so `qmake`'s `(build==host)!=target`)
