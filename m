From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Sat, 16 Apr 2022 20:02:24 +0000
Message-ID: <127902.c1100745995@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1100745995
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actively working on reestablishing a baseline for `emacsMacport` for aarch64-darwin. My goal is to get it running and then slowly add back things or fix extreme changes as needed. I pulled in some stuff from @mikroskeem's work, and I've been looking at what's common among the macports and homebrew builds. I was getting the same segfaults everyone else seemed to be experiencing when using various clang envs, but they disappeared when I went nuclear witih `CC=/usr/bin/clang`. Replacing that, even with a clang13 stdenv, seems to bring back the intermittent segfaults. I noticed as well that the homebrew formula has a hack for getting the codesign working, but not having that doesn't seem to impede running the version built with Xcode clang.

Perhaps someone who is more familiar with the macport code has an idea of what's going on here? I'm not opposed to doing what some other packages need to do in order to build, but I hope to understand a bit more about why it's necessary.
