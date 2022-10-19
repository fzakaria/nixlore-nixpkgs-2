From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moltenvk: 1.1.11 -> 1.2.0
Date: Wed, 19 Oct 2022 14:40:26 +0000
Message-ID: <196763.c1284126502@nixpkgs.nixlore.dev>
In-Reply-To: <196763@nixpkgs.nixlore.dev>
References: <196763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196763#issuecomment-1284126502
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the failures:
* **dolphin-emu-beta:** fails to build on aarch64-darwin because of sfml, which is confused about the target architecture. Fails to build on x86_64-darwin presumably due to missing Darwin dependencies in `builtInputs`.
* **vulkan-caps-viewer:** never built on Darwin. I looked at fixing it the last time MoltenVK was bumped, but it appeared non-trivial. It should be marked broken.
* **vulkan-tools:** requires Xcode to build the cube demo, which I don’t have installed in the expected location. The cube demo should probably be disabled, or precompiled files added to the repo to allow it to build with the Nix toolchain.
