From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bump luarocks packages
Date: Thu, 19 Oct 2023 17:22:11 +0000
Message-ID: <258819.c1771413540@nixpkgs.nixlore.dev>
In-Reply-To: <258819@nixpkgs.nixlore.dev>
References: <258819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258819#issuecomment-1771413540
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am tempted to merge this as is, as among the build failures, I am pretty sure most of them already fail on master, and it's simpler to fix the leaf packages with small rebuilds on master.

Took a closer look at the broken packages (on `x86_64-linux`) on `master`:

- `lua*Packages.lua-resty-openidc` is marked as broken.
- `lua*Packages.std-normalize` builds.
- `nelua` builds (only has `luacheck` as a lua dependency).
- `openrussian-cli` isn't marked as broken, but fails to build.

suggestions:

- `nelua` builds if updated to the latest revision.
- `std-normalize` is failing because it has [a new `build_dependency`](https://github.com/lua-stdlib/normalize/blob/01307e4e6cc3a2d3eba907d3a6758bcf0f3f09e2/std.normalize-git-1.rockspec#L34) that isn't packaged and that `luarocks-nix` doesn't pick up.
  - For now, I would suggest just to pin the previous version.
  - In the long term, `luarocks-nix` would need an update to support `build_dependencies`.
- `openrussian-cli` hasn't been touched in 2 years. Maybe it should be marked as broken/unmaintained?
   The repo only has 6 stars.
