From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa updates trigger too many Darwin rebuilds
Date: Sun, 02 Jan 2022 11:56:38 +0000
Message-ID: <152910.c1003704157@nixpkgs.nixlore.dev>
In-Reply-To: <152910@nixpkgs.nixlore.dev>
References: <152910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152910#issuecomment-1003704157
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The strange thing is that @matthewbauer fixed the `libglvnd` build on Darwin (https://github.com/NixOS/nixpkgs/commit/fb5bd7256dee9b6d5b2a5e28a2d139e458e11783) before https://github.com/NixOS/nixpkgs/commit/0121da2af1220a059732f00606d778339caf3e6b. And it wasn't marked as broken at that time.

The following doesn't return anything: `git log -pS broken pkgs/development/libraries/libglvnd/default.nix`.
And `git log -pS platforms pkgs/development/libraries/libglvnd/default.nix` only returns two commits: 750e7ba0d958a08cdef16a2147263586a55a3e4d and 7a39b0c43b6e8d913db2882b52e1f81b1eb96bd4 (the latter added the Darwin support).
