From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor: clean up neovim file
Date: Sun, 01 Oct 2023 14:03:52 +0000
Message-ID: <258407.rc1342141001@nixpkgs.nixlore.dev>
In-Reply-To: <258407.patch.858c210661d7@nixpkgs.nixlore.dev>
References: <258407@nixpkgs.nixlore.dev> <258407.patch.858c210661d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258407#discussion_r1342141001
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -119,13 +109,6 @@ in
> [...]
> -    cmakeFlags = [
> -      # Don't use downloaded dependencies. At the end of the configurePhase one
> -      # can spot that cmake says this option was "not used by the project".
> -      # That's because all dependencies were found and
> -      # third-party/CMakeLists.txt is not read at all.
> -      "-DUSE_BUNDLED=OFF"
> -    ]
>      ++ lib.optional (!lua.pkgs.isLuaJIT) "-DPREFER_LUA=ON"

this doesn't eval, `nix build .#neovim` will tell your (or a nix lsp).
