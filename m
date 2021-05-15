From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 15 May 2021 12:16:32 +0000
Message-ID: <122068.c841649123@nixpkgs.nixlore.dev>
In-Reply-To: <122068@nixpkgs.nixlore.dev>
References: <122068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122068#issuecomment-841649123
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also cc @thefloweringash as this apparently comes from 7869d1654517c028aa76fc1dedc9b5ac301a867a. https://github.com/primeos/nixpkgs/commit/5e27adddacb2b82dbb2a1afb5ab640a533d52cdc restores the old behaviour but isn't appropriate for Nixpkgs (was only a quick test of mine and only touches LLVM 12).

What I find a bit strange is the following:

https://github.com/NixOS/nixpkgs/commit/7869d1654517c028aa76fc1dedc9b5ac301a867a#diff-607fa2306845139140607a01382c18b2995866b7b91381da4018363819a0286bR21-R22
https://github.com/NixOS/nixpkgs/blob/7869d1654517c028aa76fc1dedc9b5ac301a867a/pkgs/development/compilers/llvm/12/compiler-rt/gnu-install-dirs.patch#L21-L22

https://github.com/NixOS/nixpkgs/commit/7869d1654517c028aa76fc1dedc9b5ac301a867a#diff-607fa2306845139140607a01382c18b2995866b7b91381da4018363819a0286bR128-R129
https://github.com/NixOS/nixpkgs/blob/7869d1654517c028aa76fc1dedc9b5ac301a867a/pkgs/development/compilers/llvm/12/compiler-rt/gnu-install-dirs.patch#L128-L129

Not sure if it's intentional that `share` is once replaced with `${CMAKE_INSTALL_FULL_INCLUDEDIR}` and once with `${CMAKE_INSTALL_FULL_DATADIR}`. Maybe `${CMAKE_INSTALL_FULL_INCLUDEDIR}` was on accident?
