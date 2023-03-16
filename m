From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 16 Mar 2023 18:40:53 +0000
Message-ID: <209870.c1472554401@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1472554401
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it though? I thought it has a stdenv rebuild almost every day so far, so big jobset didn't seem appropriate yet.

Currently the status is "timed out": https://hydra.nixos.org/build/212499265

I can `nix build -f . -L clang_11` just fine at 73e9546bf55058bd7aa4a44ad5006c143f39afa1 on x86_64.

How long do I have to wait after a "timed out" for Hydra to try again?  Also, why does it fail with "timed out"?

Edit: it looks like the timeout is [set to one hour](https://hydra.nixos.org/build/212499265) for `clang`.  Depending on how fast (and how loaded) the individual Hydra machines are there is a good chance that that is an inappropriate timeout.
