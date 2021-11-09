From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{901,921,HEAD}: fix aarch64-darwin build
Date: Tue, 09 Nov 2021 13:00:49 +0000
Message-ID: <145128.c964129385@nixpkgs.nixlore.dev>
In-Reply-To: <145128@nixpkgs.nixlore.dev>
References: <145128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145128#issuecomment-964129385
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately ghcHEAD build with ghc921 fails with the following:

```
libraries/binary/src/Data/Binary/Put.hs:103:1: error:
    Data.Binary.FloatCast: Can't be safely imported!
    The module itself isn't safe.
    |
103 | import Data.Binary.FloatCast (floatToWord, doubleToWord)
    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```

Edit: found the issue in the issue tracker: https://gitlab.haskell.org/ghc/ghc/-/issues/19631
