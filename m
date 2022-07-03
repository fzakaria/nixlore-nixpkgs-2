From: "the-mikedavis" <the-mikedavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 5.1.1 -> 5.2.0
Date: Sun, 03 Jul 2022 15:51:08 +0000
Message-ID: <179395.c1173125495@nixpkgs.nixlore.dev>
In-Reply-To: <179395@nixpkgs.nixlore.dev>
References: <179395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179395#issuecomment-1173125495
X-GitHub-Login: the-mikedavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the failure in `nix-build -A bazel_5.tests` on aarch64-darwin on this branch and in master. It looks like it's the [installCheckPhase](https://github.com/NixOS/nixpkgs/blob/73fbb75a9061d4cee01390b40f16eda2bbae1462/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix#L573-L605) that fails, specifically the `//examples/cpp:hello-success_test` target. Should I disable that check on aarch64-darwin?
