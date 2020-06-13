From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: document `dontMoveLib64` variable controlling the fixup phase
Date: Sat, 13 Jun 2020 18:02:12 +0000
Message-ID: <90246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90246
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently I ran into issue when nix moved static libraries of a foreign (MIPS) architecture from `lib64` to `lib` **silently overwriting** the contents on destination. It's a compiler supporting both x32 and x64 architectures needed to be packaged from binaries.
I've spent several hours finding the needed `dontMoveLib64` option to skip the moving, digging deeply through the whole phases/stdenv/hooks infrastructure internals.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90246
