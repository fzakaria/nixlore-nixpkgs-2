From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.phonetic-languages-phonetics-basics: fix haddockPhase
Date: Sun, 09 May 2021 17:05:34 +0000
Message-ID: <122210.c835844942@nixpkgs.nixlore.dev>
In-Reply-To: <122210@nixpkgs.nixlore.dev>
References: <122210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122210#issuecomment-835844942
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build error was
```
Data/Phonetic/Languages/SpecificationsRead.hs:8:1: error:
    parse error on input ‘{-| Provides functions to read data specifications for other modules from textual files.
-}’
  |
8 | {-| Provides functions to read data specifications for other modules from textual files.
  | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^...
```
on code like
```haskell
-- | a
--

{- | b
-}
module ...
```
my interpretation is that haddock refuses to merge 2 consecutive docstrings and wants to see only one, be it in `-- |` or `{- |` style
