From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: build failure since staging-next 2022-07-29
Date: Mon, 15 Aug 2022 02:51:02 +0000
Message-ID: <185808.c1214557217@nixpkgs.nixlore.dev>
In-Reply-To: <185808@nixpkgs.nixlore.dev>
References: <185808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185808#issuecomment-1214557217
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that there is a subtle difference with the binutils-wrapper change to how the compiler outputs assembly. I'm not sure though how gcc handles the invocation of the build pipeline internally (I think I remember that it changed a few years ago) when it is asked to output an object file vs i.e. assembly and if it should make a difference if you invoke them manually.

> When adding `sed -i 's|test_voronoi.cpp||g' tests/libslic3r/CMakeLists.txt` to `prePatch` to exclude the test, prusa-slicer builds and seems to be working normally. 

I'll create a PR with this change for now, so we get the derivation working for now, but it seems there is a deeper issue here.
