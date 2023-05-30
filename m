From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling to x86_64-darwin from aarch64-darwin seems broken
Date: Tue, 30 May 2023 19:07:54 +0000
Message-ID: <180771.c1568937174@nixpkgs.nixlore.dev>
In-Reply-To: <180771@nixpkgs.nixlore.dev>
References: <180771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180771#issuecomment-1568937174
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> anyone any workarounds until #180931 lands and/or has a rough timeline when #180931 will land? This is blocking me on a C++ codebase as well

There's an SDK packaged along [Darling](https://github.com/darlinghq/darling), a Darwin/macOS emulation layer for Linux. The author of the PR that packages `darling` demonstrates its cross-build ability in one PR comment https://github.com/NixOS/nixpkgs/pull/227765#issuecomment-1530593464.

Maybe someone could add a `pkgsCross` target called `x86_64-darling` using that SDK.

Cc: @zhaofengli
