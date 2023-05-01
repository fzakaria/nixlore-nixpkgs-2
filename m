From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcjs: fix build
Date: Mon, 01 May 2023 03:33:38 +0000
Message-ID: <228749.c1529309185@nixpkgs.nixlore.dev>
In-Reply-To: <228749@nixpkgs.nixlore.dev>
References: <228749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228749#issuecomment-1529309185
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I tried compiling the latest upstream branch ghc-8.10 (commit b7711fbca7 ), and it did not work out of the box. Failed with compilation error in ghc. So there will be some work involved in getting it to work.

```
ghc/compiler/ghci/ByteCodeAsm.hs:387:39: error:
    • Variable not in scope: bci_PUSH_ALTS_T :: Word16
    • Perhaps you meant data constructor ‘PUSH_ALTS_T’ (imported from ByteCodeInstr)
    |
387 |                                  emit bci_PUSH_ALTS_T
```
