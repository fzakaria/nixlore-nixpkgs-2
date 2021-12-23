From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: patch for uname to show the correct arch on arm macos
Date: Thu, 23 Dec 2021 04:04:54 +0000
Message-ID: <151484.c1000027361@nixpkgs.nixlore.dev>
In-Reply-To: <151484@nixpkgs.nixlore.dev>
References: <151484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151484#issuecomment-1000027361
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be undesireable for our coreutils uname to be rosetta aware though, as it would break compiling x86_64 stuff on aarch64-darwin natively using Rosetta in a lot of cases.

This is a great point, so our desired behaviour is that `x86_64-darwin` uname should always output `i386`,`x86_64`, and `aarch64-darwin` should always output `arm`, `arm64` regardless of whether they're running under rosetta or not, then the user can configure which architecture they want to target using the `system` attribute of nixpkgs as usual.

I've tested it by running `NIX_PATH=nixpkgs=$(pwd) nix-shell --option system $system -p coreutils --run 'uname -p'`and that's how it works now.
