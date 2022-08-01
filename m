From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: disable multibitDepthSupport on riscv
Date: Mon, 01 Aug 2022 01:51:35 +0000
Message-ID: <184346.c1200591241@nixpkgs.nixlore.dev>
In-Reply-To: <184346@nixpkgs.nixlore.dev>
References: <184346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184346#issuecomment-1200591241
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually an upstream build system issue, searching through the build log, you can see: https://bitbucket.org/multicoreware/x265_git/src/20255e6f0ead5b2ef65a520f202cedd5965f8541/source/CMakeLists.txt#lines-92 being printed, and after that the x86 assembly optimized part of the code is accidentally compiled in, causing the build failure. A workaround I have in my tree is to set
```nix
(mkFlag (!stdenv.hostPlatform.isRiscV) "ENABLE_ASSEMBLY")
```
