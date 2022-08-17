From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.38 -> 2.39
Date: Wed, 17 Aug 2022 19:18:44 +0000
Message-ID: <185297.c1218399256@nixpkgs.nixlore.dev>
In-Reply-To: <185297@nixpkgs.nixlore.dev>
References: <185297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185297#issuecomment-1218399256
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `override { linux_default = packages.linux_5_19; }` this PR successfully builds:

- powerpc64le-linux
  - [x] full workstation except ghc and its referrers
  - [x] ghc and its referrers
- mips64el-linux-gnuabi64
  - cross from powerpc64le-linux
    - [x] bootstrap-files
    - [x] full router environment
  - native
    - [x] stdenv
    - [x] full router environment
- mips64el-linux-gnuabin32
  - cross from powerpc64le-linux
    - [x] bootstrap-files
  - native
    - [x] stdenv
    - [ ] full router environment (building)

LGTM if we can figure out what to do about the `linux_default` situation.
