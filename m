From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsBuildBuild.pkgsi686Linux in pkgsCross is build for cross platform
Date: Mon, 30 Jan 2023 13:50:23 +0000
Message-ID: <212494.c1408663415@nixpkgs.nixlore.dev>
In-Reply-To: <212494@nixpkgs.nixlore.dev>
References: <212494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212494#issuecomment-1408663415
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For completeness, my original entry point to this was `stdenv_32bit` which uses `gcc_multi`. The typical approach in the packaging when software needs a 32-bit host compiler, I would expect, is to use `stdenv_32bit`. The same applies when I need it to compile some build tool during cross-compilation. I would simply use `buildPackages.stdenv_32bit` but that doesn't work, and neither does `buildPackages.buildPackages.stdenv_32bit`. Those environments consider a local system to be `i686` but a host system to be the cross-compilation target.
