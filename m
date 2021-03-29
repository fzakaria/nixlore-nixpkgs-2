From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Mon, 29 Mar 2021 04:32:20 +0000
Message-ID: <111487.c809057951@nixpkgs.nixlore.dev>
In-Reply-To: <111487@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#issuecomment-809057951
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I finally got this building (before the merge with staging at least) in the native case in all those ways listed! I'll now turn to trying to get things upstreamed, so we can do this without it being a huge maintainence burdens.

One might ask "do multiple outputs really matter that much?" And I can't really justify that alone other than that I got sucked into the challenge. But, the larger picture is it's a good "stress test" to our cc-wrapper, and the changes to LLVM are also good to perhaps steer it away from making the CMake quite complex and bespoke. Broader still, in the vain of https://github.com/NixOS/nixpkgs/issues/21471 we want the tool-chains and libraries to be "as normal as possible", and multiple outputs / CMake's `GNUInstallDirs` is a very normal thing.

Finally, in the specific case of cross, `llvm-config-native` must be in a `$dev` not `$out` since only there are things for the build rather than host platform allowed to be installed.  `llvm-config` is a bit "too relocatable", so these changes are needed to making moving it there work and it not think that we just relocated `$out` to a different location.
