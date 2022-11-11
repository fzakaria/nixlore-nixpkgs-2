From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Run `nixosTests` on darwin
Date: Fri, 11 Nov 2022 15:51:22 +0000
Message-ID: <193336.c1311872422@nixpkgs.nixlore.dev>
In-Reply-To: <193336@nixpkgs.nixlore.dev>
References: <193336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193336#issuecomment-1311872422
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and `nixosTest` should be superseded by a new function that takes a module argument instead of behaving like `callPackage`. Sadly those behaviors are mutually exclusive.
I did add [`nixpkgsFlake.lib.nixos.runTest`](https://nixos.org/manual/nixos/unstable/index.html#sec-call-nixos-test-outside-nixos), which takes a module, but leaves the `pkgs` and `hostPkgs` for you to set. Not exactly the answer to your question, but perhaps a solution?
