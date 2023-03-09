From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magma: fix #220343 and separate CUDA build/run-time dependencies
Date: Thu, 09 Mar 2023 22:27:23 +0000
Message-ID: <220366.c1462914487@nixpkgs.nixlore.dev>
In-Reply-To: <220366@nixpkgs.nixlore.dev>
References: <220366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220366#issuecomment-1462914487
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge I *just* understood what you meant now when you asked whether setting `CUDAHOSTCXX` was still needed. You're right, it's not necessary since you're setting it here: https://github.com/NixOS/nixpkgs/blob/a59944f1c11a5e1a6bd33cad379dae257d4bf40b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix#L50

Build fines without it, too: no more errors when trying to detect the CUDA version during CMake's configurePhase.
