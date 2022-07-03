From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pygobject3: fix build when cross-compiling
Date: Sun, 03 Jul 2022 00:52:56 +0000
Message-ID: <179891.c1172986290@nixpkgs.nixlore.dev>
In-Reply-To: <179891@nixpkgs.nixlore.dev>
References: <179891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179891#issuecomment-1172986290
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I reproduced the cross failure with `nix-build -A pkgsCross.aarch64-multiplatform.python310Packages.pygobject3`, but the PR doesn't fix it for me.
> 
> It fails during the configuration phase: `` meson: line 3: syntax error near unexpected token `lambda' ``

That happens when the wrong architecture python is used

Fix in https://github.com/NixOS/nixpkgs/pull/177538
