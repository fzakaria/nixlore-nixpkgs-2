From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Sat, 02 Apr 2022 07:44:09 +0000
Message-ID: <166879.c1086578776@nixpkgs.nixlore.dev>
In-Reply-To: <166879@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#issuecomment-1086578776
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't this be a part of autoreconfHook?

Unfortunately autoreconfHook isn't called by default.  So a stdenv adapter would still be needed (to add autoreconfHook as an extra dependency).

Calling autoreconfHook instead of fixPathToUsrBinFileInConfigureScript could be done in theory, but in practice autoreconfHook breaks a lot of packages -- it uses the latest autotools instead of whatever version was used when the package was created.  The ./configure script is basically a vendored dependency.  The long-run, decade-scale fix is to upgrade to libtool 2.4.7 **_and_** wait for all the packages in nixpkgs to run autoreconf upstream (and fix the breakage that occurs).

The breakage caused by blindly autoreconfHook'ing things is why I prefer this PR over  #166722.  I tried getting `pkgsCross.mips64el-linux-gnuabi64.nix_2_4` to build with that one and it just turned into a huge mess of having to bodge one package after another.  With this PR I just (minutes ago) finished cross-compiling `nix_2_4` and everything else that runs on my routers, quite a lot of software, and the only additional patch needed is for `libidn2` (since it decides to autoreconf *itself* when it detects changes to `configure`).
