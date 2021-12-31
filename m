From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] llvmPackages*.libllvm: drop outputs.patch for llvm-config.patch
Date: Fri, 31 Dec 2021 15:11:54 +0000
Message-ID: <152944.c1003397964@nixpkgs.nixlore.dev>
In-Reply-To: <152944@nixpkgs.nixlore.dev>
References: <152944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152944#issuecomment-1003397964
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this *will* cause a regression for cross compilation (see also <https://github.com/NixOS/nixpkgs/pull/148367>), which can be (better) fixed along the lines of <https://github.com/NixOS/nixpkgs/pull/152776/commits/46240c36687ed7699628a7a97d360d0c91007d76>.

Basically `outputs.patch` will set `ActiveLibDir` to a hard coded `$lib/lib` value (previously only if `--link-shared`, since #148367 in both cases). The problem appears only in the first place because `llvm-config-native` is produced by running cmake configure again with a different host platform. For this, basically all flags passed to cmake originally are dropped, so we need to pass `CMAKE_INSTALL_*` again explicitly to the native configure step in order for `llvm-config-native` to produce correct results.

cc @r-burns

I'll port the cross fix commit to all other LLVM versions and push it here later.
