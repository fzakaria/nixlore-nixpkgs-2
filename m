From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_pandoc_2.19.2_=E2=86=92_3.1.1?=
Date: Sun, 02 Apr 2023 10:35:43 +0000
Message-ID: <221165.c1493293206@nixpkgs.nixlore.dev>
In-Reply-To: <221165@nixpkgs.nixlore.dev>
References: <221165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221165#issuecomment-1493293206
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The trouble with https://github.com/seam345/nixpkgs/commit/89e6e477c8357a087e863db562d2fa8d9fe5ba29 is that pkgs/development/haskell-modules/hackage-packages.nix is routinely auto-regenerated, so changes made there by hand will be quickly lost.  pkgs/development/haskell-modules/HACKING.md describes the auto-regeneration process.

The auto-generation pulls version information from stackage.  Pandoc versions in stackage:

| Resolver | GHC version | Pandoc version |
| ---------- | ------------- | ------------ |
| lts-19.33 | 9.0.2 | 2.17.1.1 |
| lts-20.11 | 9.2.5 | 2.19.2 |
| lts-20.12 | 9.2.6 | 2.19.2 |
| lts-20.16 | 9.2.7 | 2.19.2 |
| nightly-2023-04-02 | 9.4.4 | 3.0.1 |

When i try various ways of following the HACKING.md process, I get these failures:

| Method | Target | Failure in | Error message |
| ---------- | --------- | ------------------- | ------------------- |
| HEAD | haskellPackages.pandoc_3_1_1 | pandoc-3.1.1 | Setup: Encountered missing or private dependencies: doctemplates >=0.11 && <0.12, gridtables >=0.1 && <0.2, jira-wiki-markup >=1.5 && <1.6, mime-types >=0.1.1 && <0.2, pandoc-types >=1.23 && <1.24, texmath >=0.12.6 && <0.13 |
| HEAD | haskell.packages.ghc944.pandoc_3_1_1 | string-qq-0.0.4 | Error: Setup: Encountered missing or private dependencies: text >=1.2 && <1.3 |
| resolver: LTS |  haskellPackages.pandoc_3_1_2 | pandoc-3.1.2 | Setup: Encountered missing or private dependencies: doctemplates >=0.11 && <0.12, gridtables >=0.1 && <0.2, jira-wiki-markup >=1.5.1 && <1.6, mime-types >=0.1.1 && <0.2, pandoc-types >=1.23 && <1.24, texmath >=0.12.7 && <0.13 |
| resolver: LTS | haskell.packages.ghc944.pandoc_3_1_2 | evaluation | error: attribute 'lens_5_2_1' missing |
| resolver: LTS + lens reference fix | haskell.packages.ghc944.pandoc_3_1_2 | string-qq | Error: Setup: Encountered missing or private dependencies: text >=1.2 && <1.3 |
| resolver: LTS + drop restrictions in update-stackage.sh | pandoc | pandoc-3.1.2 | Setup: Encountered missing or private dependencies: doctemplates >=0.11 && <0.12, gridtables >=0.1 && <0.2, jira-wiki-markup >=1.5.1 && <1.6, mime-types >=0.1.1 && <0.2, pandoc-types >=1.23 && <1.24, texmath >=0.12.7 && <0.13 |
| resolver: LTS + drop restrictions in update-stackage.sh | haskell.packages.ghc944.pandoc | evaluation | error: attribute 'lens_5_2_1' missing |
| resolver: LTS + drop restrictions in update-stackage.sh + lens reference fix | haskell.packages.ghc944.pandoc | string-qq | Error: Setup: Encountered missing or private dependencies: text >=1.2 && <1.3 |
| resolver: Nightly | pandoc | evaluation | error: infinite recursion encountered |
| resolver: Nightly | haskellPackages.pandoc_3_1_2 | evaluation | error: infinite recursion encountered |
| resolver: Nightly | haskell.packages.ghc944.pandoc | evaluation | error: attribute 'aeson_2_1_2_1' missing |
| resolver: Nightly | haskell.packages.ghc944.pandoc_3_1_2 | evaluation | error: attribute 'aeson_2_1_2_1' missing |

I don't know where to go from here.
