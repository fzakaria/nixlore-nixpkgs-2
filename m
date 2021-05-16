From: "ifreund" <ifreund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: river isn't reproducible, and possibly everything that uses zig
Date: Sun, 16 May 2021 15:16:51 +0000
Message-ID: <123187.c841831265@nixpkgs.nixlore.dev>
In-Reply-To: <123187@nixpkgs.nixlore.dev>
References: <123187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123187#issuecomment-841831265
X-GitHub-Login: ifreund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is exactly what the creator of the issue is pointing at as a problem, and the only good solution (at least in the Nix way) is to make all programs compiled with Zig target baseline x86_64 (or ultimately whichever features the Nixpkgs pipeline allows in C/C++ derivations)
> The idea of packaging with Nix is not just "being able to compile and done" but rather being able to compile deterministically.

Indeed, passing `-Dtarget=x86_64-native` to `zig build` is the correct solution here, and will produce a binary for baseline x86_64. After the next zig release (planned for ~2 weeks from now) passing `-Dcpu=baseline` will be an even better way of doing this, allowing the target to be entirely detected from the host system and allowing specific cpu features to be enabled/disabled.
