From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Partially_revert_"haskellPackages.mkDerivation:?= =?utf-8?q?_propagate_pc_deps_for=E2=80=A6?=
Date: Fri, 13 Oct 2023 16:20:19 +0000
Message-ID: <260907.c1761778173@nixpkgs.nixlore.dev>
In-Reply-To: <260907@nixpkgs.nixlore.dev>
References: <260907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260907#issuecomment-1761778173
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If if do

```
  sdl2-gfx = overrideCabal prev.sdl2-gfx { __onlyPropagateKnownPkgConfigModules = true; };
  ```
  
  then I get
  
  ```
         > Error: Setup: The program 'pkg-config' version >=0.9.0 is required but it
       > could not be found.
       >
```
