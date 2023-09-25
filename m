From: "Pegasust" <Pegasust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua/liblpeg: init at 1.0.2-1
Date: Mon, 25 Sep 2023 18:11:18 +0000
Message-ID: <257003.c1734237562@nixpkgs.nixlore.dev>
In-Reply-To: <257003@nixpkgs.nixlore.dev>
References: <257003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257003#issuecomment-1734237562
X-GitHub-Login: Pegasust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay thanks for the inputs everyone, I'll attempt a patch that modifies `neovim/default.nix` to have this override lpeg portion of it to reduce confusion from the many moving pieces:
- The author of lpeg may patch this up to favor clang since from what I've learned, Lua FFI on Darwin favors clang toolchain.
- lpeg and liblpeg is fine on its own for `x-linux`, I could add a guard to make `liblpeg`'s fix be specific to `darwin`, but as pointed out earlier, this really depends on the author, neovim just needs `.dylib` version of `lpeg`
The described patch would not cause many rebuilds due to `lpeg` being overriden
