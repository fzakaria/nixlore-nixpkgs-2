From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: use `uniq` in the type of system.build
Date: Thu, 20 Jan 2022 22:13:11 +0000
Message-ID: <155963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155963
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unspecified` will happily concatenate strings together from two unrelated modules, causing spurious errors (see #155925).

Ideally we could make system.build a submodule with a few distinguished options like installBootLoader, but I don't think this is necessary right now.

I've tested this by running a vm with `build-vm-with-bootloader`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/155963
base-commit: 85a25595654ce33809eff2e3fd1703452164f4af
