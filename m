From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Partially_revert_"haskellPackages.mkDerivation:?= =?utf-8?q?_propagate_pc_deps_for=E2=80=A6?=
Date: Sat, 14 Oct 2023 09:19:33 +0000
Message-ID: <260907.c1762750875@nixpkgs.nixlore.dev>
In-Reply-To: <260907@nixpkgs.nixlore.dev>
References: <260907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260907#issuecomment-1762750875
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to build

```
  sdl2-gfx = addPkgconfigDepends (addSetupDepends (overrideCabal prev.sdl2-gfx (old : old // { __onlyPropagateKnownPkgConfigModules = true; } // old)) [pkgs.pkg-config pkgs.SDL2]) [pkgs.SDL2];
  ```
