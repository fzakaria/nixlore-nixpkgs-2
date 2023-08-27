From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.clion: `$LD_LIBRARY_PATH` leaks into projects as path to search libraries to link
Date: Sun, 27 Aug 2023 02:18:09 +0000
Message-ID: <141593.c1694549705@nixpkgs.nixlore.dev>
In-Reply-To: <141593@nixpkgs.nixlore.dev>
References: <141593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141593#issuecomment-1694549705
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had this come up again trying to build a program with gcc 13 in CLion. Simply removing `stdenv.cc.cc.lib` from `LD_LIBRARY_PATH` in [pkgs/applications/editors/jetbrains/linux.nix](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/editors/jetbrains/linux.nix) fixes the issue and doesn't appear to break clion, idea, or rider.
