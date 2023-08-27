From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine64Packages.unstable: 8.13 -> 8.14
Date: Sun, 27 Aug 2023 20:51:11 +0000
Message-ID: <251357.c1694759413@nixpkgs.nixlore.dev>
In-Reply-To: <251357@nixpkgs.nixlore.dev>
References: <251357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251357#issuecomment-1694759413
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m running `nixpkgs-review` for Darwin on this PR. Every build failed. There are three cases:

1. `configure: error: The compiler doesn't support -mabi=ms. Use gcc instead of clang, or install mingw-w64.`
2. `xargs: strip: terminated by signal 11`
3. `rm: cannot remove 'loader/wine64-preloader': No such file or directory`

For the first one, it appears Wine is being built without MinGW, which is the default for stable releases. Both of those failures are for 8.0.2, which is the stable release. Darwin should probably be marked broken when MinGW support is disabled.

For the second one, it’s very strange. The build process attempts to strip the Wine DLLs during the `installPhase`, and eventually it crashes. Interestingly, it doesn’t happen when I build Wine using the clang 16 stdenv. The clang 16 stdenv uses `llvm-strip` instead of `strip` from cctools. It may be that Wine needs the updated stdenv to continue building on Darwin.

For the third, this happened with wow64 builds. It may be Wow64 needs some tweaks to build on Darwin. I can take a look at this, but any fixes are going to be made assuming the clang 16 stdenv from #241692.
