From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-04-15
Date: Sat, 16 Apr 2022 00:11:10 +0000
Message-ID: <168737.c1100478550@nixpkgs.nixlore.dev>
In-Reply-To: <168737@nixpkgs.nixlore.dev>
References: <168737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168737#issuecomment-1100478550
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @NixOS/qt-kde, I would appreciate help unbreaking Qt 5.12 and 5.14; there is an issue with the gcc bump on x86_64-linux (10 → 11) regarding `limits.h` not being included in some source files.

Easiest fix would be to use gcc10 on those 2 versions but when I attempted an override on top-level/all-packages.nix (by removing the `inherit stdenv` and adding a `stdenv = if stdenv.cc.isGNU then gcc10Stdenv else stdenv`) the inner modules kept using gcc11 (tried with `libsForQt512.qtbase` and `libsForQt514.qtbase`. Is there a way to override the gcc version for all modules?
