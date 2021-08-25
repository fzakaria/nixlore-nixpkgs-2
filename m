From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 2.0.10 -> 2.0.26
Date: Wed, 25 Aug 2021 09:36:48 +0000
Message-ID: <133217.c905342570@nixpkgs.nixlore.dev>
In-Reply-To: <133217@nixpkgs.nixlore.dev>
References: <133217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133217#issuecomment-905342570
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius can you provide the full expression that builds on nixpkgs master, but not on this branch?

On master, I don't know. On nixpkgs unstable (more or less recent versions of it), https://github.com/RaitoBezarius/nixexprs/blob/master/pkgs/science/lean/emscripten.nix shows two very different errors with the emscripten 2.0.10 and the emscripten on this branch.

The first one fails due to LLVM version mismatches (very late), the second one fails due to being unable to write in the default cache directory of emscripten which is a nix store path (very early).

To reproduce this, having a local checkout of my repository and doing `nix-build -E 'import ./default.nix {}; with pkgs.lean."3.32.1"; [ emscripten (emscripten.override { emscripten = <provide the emscripten of this branch>; }) ]` should exhibit the behaviors mentioned above.

All in all, I do not want this to be a blocking point of this pull request, if people are okay with it, I prefer to move on and see what can be done to fix it.
