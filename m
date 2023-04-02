From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_pandoc_2.19.2_=E2=86=92_3.1.1?=
Date: Sun, 02 Apr 2023 19:55:54 +0000
Message-ID: <221165.c1493426234@nixpkgs.nixlore.dev>
In-Reply-To: <221165@nixpkgs.nixlore.dev>
References: <221165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221165#issuecomment-1493426234
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

History: 2022 Nov: [Latest pandoc [2.19.2] does not build](https://discourse.nixos.org/t/latest-pandoc-does-not-build/22911)

Trying another tack:

| Method | Target | Failure in | Error message |
| --------- | --------- | ------------- | ------------------- |
| HEAD | haskellPackages.pandoc_3_1_1 | pandoc-3.1.1 | Setup: Encountered missing or private dependencies: doctemplates >=0.11 && <0.12, gridtables >=0.1 && <0.2, jira-wiki-markup >=1.5 && <1.6, mime-types >=0.1.1 && <0.2, pandoc-types >=1.23 && <1.24, texmath >=0.12.6 && <0.13 |
| HEAD | haskell.packages.ghc944.pandoc_3_1_1 | string-qq-0.0.4 | Error: Setup: Encountered missing or private dependencies: text >=1.2 && <1.3 |
| HEAD + doJailBreak | haskellPackages.pandoc_3_1_1 | pandoc-3.1.1 | src/Text/Pandoc/Shared.hs:850:17: error: Not in scope: data constructor ‘Figure’ |
| HEAD + doJailBreaks | haskell.packages.ghc944.pandoc_3_1_1 | pandoc-3.1.1 | src/Text/Pandoc/Shared.hs:850:17: error: Not in scope: data constructor ‘Figure’ |
| HEAD + doJailBreak + pandoc-types_1_23 | haskellPackages.pandoc_3_1_1 | pandoc-3.1.1 | src/Text/Pandoc/Parsing/GridTable.hs:141:16: error: Not in scope: ‘GT.arrayTableFoot’ NB: the module ‘Text.GridTable’ does not export ‘arrayTableFoot’.  Suggested fix: Perhaps use ‘GT.arrayTableHead’ (imported from Text.GridTable) |
| HEAD + doJailBreaks + pandoc-types_1_23 | haskell.packages.ghc944.pandoc_3_1_1 | pandoc-3.1.1 | src/Text/Pandoc/Parsing/GridTable.hs:141:16: error: Not in scope: ‘GT.arrayTableFoot’ NB: the module ‘Text.GridTable’ does not export ‘arrayTableFoot’.  Suggested fix: Perhaps use ‘GT.arrayTableHead’ (imported from Text.GridTable) |
| HEAD + doJailBreak + pandoc-types_1_23 + gridtables_0_1_0_0 | haskellPackages.pandoc_3_1_1 | pandoc-3.1.1 | /nix/store/...-binutils-2.40/bin/ranlib: unable to copy file 'dist/build/libHSpandoc-3.1.1-3qgYOMb5A4LEp1wMeZkvJA-ghc9.2.7.a'; reason: Success |
| HEAD + doJailBreaks + pandoc-types_1_23 + gridtables_0_1_0_0 | haskell.packages.ghc944.pandoc_3_1_1 | pandoc-3.1.1 | /nix/store/...-binutils-2.40/bin/ranlib: unable to copy file 'dist/build/libHSpandoc-3.1.1-3qgYOMb5A4LEp1wMeZkvJA-ghc9.2.7.a'; reason: Success |

So [this way](https://github.com/NixOS/nixpkgs/compare/master...chkno:nixpkgs:pandoc3-wip) seems to get much closer, but still doesn't quite get there.
