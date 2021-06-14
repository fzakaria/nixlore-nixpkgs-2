From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling Nix to aarch64-darwin fails with infinite recursion
Date: Mon, 14 Jun 2021 14:29:51 +0000
Message-ID: <126829.c860731359@nixpkgs.nixlore.dev>
In-Reply-To: <126829@nixpkgs.nixlore.dev>
References: <126829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126829#issuecomment-860731359
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current theory is that `pkgsCross.aarch64-darwin.buildPackages.python3` for some reason pulls in `pkgsCross.aarch64-darwin.buildPackages.targetPackages.openssl` instead of `pkgsCross.aarch64-darwin.buildPackages.openssl` as part of its `buildInputs`, but I can't quite figure out *why*.
