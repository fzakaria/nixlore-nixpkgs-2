From: "ikskuh" <ikskuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: river isn't reproducible, and possibly everything that uses zig
Date: Sun, 16 May 2021 09:56:37 +0000
Message-ID: <123187.c841794386@nixpkgs.nixlore.dev>
In-Reply-To: <123187@nixpkgs.nixlore.dev>
References: <123187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123187#issuecomment-841794386
X-GitHub-Login: ikskuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that zig basically uses something like -march=native by default, which is questionable to say at least.
> I couldn't find an easy way to fix it, so i will leave this as an issue.

This is correct, zig builds for the current host by default. If a cross-compile should be performed, a target triple should be given (`x86_64-linux-gnu`) for example, assuming glibc/GNU abi is used. This is usually passed by `zig build -Dtarget=x86_64-linux-gnu` to a build script or via `zig build-exe -target x86_64-linux-gnu` on a normal build command line.


The code here only builds for the local machine, so it might not be shared with other machines:
https://github.com/NixOS/nixpkgs/blob/89f90fda19e1da898703c72e76aa6127d3a4a3d5/pkgs/applications/window-managers/river/default.nix#L28-L32
