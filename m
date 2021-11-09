From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: enable tests
Date: Tue, 09 Nov 2021 20:40:19 +0000
Message-ID: <144762.c964524719@nixpkgs.nixlore.dev>
In-Reply-To: <144762@nixpkgs.nixlore.dev>
References: <144762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144762#issuecomment-964524719
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have broken cross-compilation, since the checkPhase now runs unconditionally (causing an e.g. aarch64 binary to be attempted to run on x86). It could be conditioned `stdenv.buildPlatform == stdenv.hostPlatform`, but I can also imagine that not running the `checkPhase` for the second build would be acceptable too. In that case it doesn't complicate the derivation too much.
