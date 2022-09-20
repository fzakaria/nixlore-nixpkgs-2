From: "wereHamster" <wereHamster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs upstream uses openssl 3
Date: Tue, 20 Sep 2022 08:43:11 +0000
Message-ID: <179346.c1252032157@nixpkgs.nixlore.dev>
In-Reply-To: <179346@nixpkgs.nixlore.dev>
References: <179346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179346#issuecomment-1252032157
X-GitHub-Login: wereHamster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to revert to openssl 1.1 (due to reasons…), but .override doesn't work:

```
pkgs.nodejs.override { openssl = pkgs.openssl_1_1; };
```

fails with

```
error: anonymous function at /nix/store/7xvq2zg4c26lp9gd1afv2j118zsn41xw-nixpkgs/nixpkgs/pkgs/development/web/nodejs/v18.nix:1:1 called with unexpected argument 'openssl'

       at /nix/store/7xvq2zg4c26lp9gd1afv2j118zsn41xw-nixpkgs/nixpkgs/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|
(use '--show-trace' to show detailed location information)
```

Overriding openssl works with (some) other packages, for example curl. Is there anything that can be done in the definition of the nodejs packages to allow it?
