From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildGoModule`: Binaries are not stripped by default. Proposal to add `-s -w` ldflags by default
Date: Wed, 21 Sep 2022 02:34:13 +0000
Message-ID: <177698.c1253131708@nixpkgs.nixlore.dev>
In-Reply-To: <177698@nixpkgs.nixlore.dev>
References: <177698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177698#issuecomment-1253131708
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can set stripDebugFlags to -s (note the lowercase) by default in buildGo{Module,Package} to get parity with setting the flags.

https://github.com/NixOS/nixpkgs/blob/0fdc7224a24203d9489bc52892e3d6121cacb110/pkgs/stdenv/darwin/default.nix#L65

Doesn't seem like we have a way of doing this consistently with strip. Guess that bring us back to where we started, setting `defaultLdflags` even though it will only work for packages using the default `buildPhase`.
