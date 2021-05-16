From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: river isn't reproducible, and possibly everything that uses zig
Date: Sun, 16 May 2021 15:03:03 +0000
Message-ID: <123187.c841829471@nixpkgs.nixlore.dev>
In-Reply-To: <123187@nixpkgs.nixlore.dev>
References: <123187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123187#issuecomment-841829471
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Zig takes everything from host e.g libc, ABI, cpu architecture so building it on user's hardware will use those attributes according to their hardware, ABI and libc.

This is exactly what the creator of the issue is pointing at as a problem, and the only good solution (at least in the Nix way) is to make all programs compiled with Zig target baseline x86_64 (or ultimately whichever features the Nixpkgs pipeline allows in C/C++ derivations)
The idea of packaging with Nix is not just "being able to compile and done" but rather being able to compile deterministically.
