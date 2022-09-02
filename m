From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid hardcoding toolchains in build tools / compilers
Date: Fri, 02 Sep 2022 11:14:00 +0000
Message-ID: <185742.c1235373223@nixpkgs.nixlore.dev>
In-Reply-To: <185742@nixpkgs.nixlore.dev>
References: <185742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185742#issuecomment-1235373223
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is an extremely valuable goal to pursue. I am currently cross-compiling packages for embedded platforms that do not use nix at all. The hassle resides in 1. coaxing upstream binary toolchain into a valid stdenv, and 2. fixing all the nixpkgs pacakges that do not compile correctly with --rootfs.
Coaxing the stdenv means splitting the toolchain into a libc, a cc and the bintools that work together.

Do I understand correctly that what you wnat is introduce flexibility to specify these tools dynamically at runtime. Any idea on how to implement this in practice so that we can still specify the tools inside nix when it makes sense ?
