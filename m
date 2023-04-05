From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 05 Apr 2023 20:34:07 +0000
Message-ID: <209870.c1498118210@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1498118210
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very unknowledgable on any of this (and mostly subscribed to this thread out of curiousity and to learn more about the gcc bootstrap in nixpkgs), but it is probably worth noting that `-nodefaultrpaths` is a GCC 12.2+ flag only for the patched aarch64-darwin GCCs introduced in https://github.com/iains/gcc-12-branch/commit/07d831a7cdc20efdc6fe504a9d291050eec0705a

So Clang will not be able to use that flag and the maintainer for the fork that we apply patches from for aarch64-darwin suggests to not try bootstrapping with Clang to avoid that (see https://github.com/iains/gcc-darwin-arm64/issues/103#issuecomment-1446490721 and https://github.com/iains/gcc-12-branch/issues/18)

Gentoo also currently has trouble bootstrapping GCC 12.2 on aarch64-darwin with Clang (see https://bugs.gentoo.org/895334) and apparently may just turn off the the embedded rpaths using `--disable-darwin-at-rpath` to deal with it (I don't even know if that feature benefits Nix? Idk what it is really and am well out of my depth on this. I just happened to see Gentoo was having the same problems and thought I'd share the knowledge here)
