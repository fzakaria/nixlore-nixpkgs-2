From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: Add aarch64-linux and aarch64-darwin platforms
Date: Tue, 03 Jan 2023 08:20:53 +0000
Message-ID: <208397.c1369492296@nixpkgs.nixlore.dev>
In-Reply-To: <208397@nixpkgs.nixlore.dev>
References: <208397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208397#issuecomment-1369492296
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is due to the derivation always using the sse2 backend for its tests, which is obviously not going to work on ARM.  We should use a different backend on ARM.  Maybe [this line](https://github.com/NixOS/nixpkgs/blob/454e81780251b7d241a150e941e73573dbca25bc/pkgs/development/compilers/ispc/default.nix#L5) should be made conditional on the architecture.
