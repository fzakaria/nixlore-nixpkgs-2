From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugin specific snippets
Date: Tue, 13 Aug 2024 21:05:42 +0000
Message-ID: <172538.c2287137712@nixpkgs.nixlore.dev>
In-Reply-To: <172538@nixpkgs.nixlore.dev>
References: <172538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172538#issuecomment-2287137712
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be my preferred approach:

Luarocks has a [`external_dependencies`](https://github.com/luarocks/luarocks/wiki/Rockspec-format) option. We should be able to utilise this as follows:

- Update [the rockspec](https://luarocks.org/manifests/tami5/sqlite-v1.2.2-0.rockspec) to use `external_dependencies`.
- Fix the sqlite.lua library so that it can auto-detect the sqlite library and fall back to `g:sql_clib_path` if it isn't found.
  This would probably need a similar mechanism that luarocks uses.
- I don't think it will be possible for luarocks-nix to make use of the `external_dependencies`[^1], so this would require an override.
  But the luarocks build should fail if the external dependency isn't present. And specifying them becomes the responsibility of the upstream plugin author.

This would be more work initially, but I think we could speed up adoption if we add a section to [the neorocks best practices guide](https://github.com/mrcjkb/nvim-best-practices).

[^1]: The format is `{ EXPAT = { header = "expat.h" } }`
