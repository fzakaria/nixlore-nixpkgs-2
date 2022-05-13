From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sile: Note exta dependencies when built with older Luas
Date: Fri, 13 May 2022 22:03:14 +0000
Message-ID: <172931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172931
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See discussion in #172749.

Specifically, [this comment](https://github.com/NixOS/nixpkgs/pull/172749#issuecomment-1125824908).

The `compat53` LuaRock is only need by SILE on Lua prior to 5.3. An earlier PR that changed the default from 5.2 to 5.4 overlooked this.

Additionally, the `bit32` LuaRock is needed for Lua 5.1. This was never spotted because 5.2 was the default and it didn't matter.

The `bit32` dependency could be skipped on LuaJIT which provides an alternative built in that SILE also supports (`luabitop`), but I wasn't sure about the syntax for that here. It won't hurt this way, it just isn't fully optimized.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172931
base-commit: a377a691d502c34842ab9af9de9a4f89cafd1fc8
