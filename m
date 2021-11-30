From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] haskell.compiler.*: mark as unsupported on aarch64-darwin
Date: Tue, 30 Nov 2021 21:38:08 +0000
Message-ID: <147964.c983043524@nixpkgs.nixlore.dev>
In-Reply-To: <147964@nixpkgs.nixlore.dev>
References: <147964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147964#issuecomment-983043524
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sternenseemann any idea what broke things today? https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/cachix.aarch64-darwin

Right, forgot to mention it above apparently. The regression was probably introduced in #147260, my theory is that it has something to do with changing the LLVM version, but I can't be sure. It would be great if someone could do a `git bisect` and determine which commit in that PR broke `haskellPackages.th-abstraction` precisely.

Additionally it would be helpful if someone could check `log(1)` to determine *why* exactly `Setup` gets killed.
