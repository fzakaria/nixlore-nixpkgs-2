From: "gdinh" <gdinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libamplsolver: add darwin support
Date: Tue, 16 Aug 2022 17:52:01 +0000
Message-ID: <186878.c1216962258@nixpkgs.nixlore.dev>
In-Reply-To: <186878@nixpkgs.nixlore.dev>
References: <186878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186878#issuecomment-1216962258
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This push addresses @SuperSandro2000's comments, as well as unbreaking ipopt on Darwin by linking it by default to the library built by libamplsolver. Previously, attempting to build ipopt would produce this result:

```
error: builder for '/nix/store/idmzayi0f8z39p9s0db2nslwsnmfp44q-ipopt-3.14.5.drv' failed with exit code 2;
       last 10 log lines:
       >   CXXLD    libipoptamplinterface.la
       > ld: library not found for -lamplsolver
```
