From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move CompCert into coqPackages.
Date: Tue, 08 Jun 2021 17:16:16 +0000
Message-ID: <126214.c856948505@nixpkgs.nixlore.dev>
In-Reply-To: <126214@nixpkgs.nixlore.dev>
References: <126214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126214#issuecomment-856948505
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it turns out that this error was already present in `master`... I just ran `NIXPKGS_ALLOW_UNFREE=1 nix build -f . coqPackages_8_11.VST` and got:

```
builder for '/nix/store/jp4xk0pnkkb57vbz50g1p025aygi2h8j-compcert-3.7.drv' failed with exit code 2; last 10 log lines:
  File "cparser/pre_parser.mli", line 114, characters 10-56:
  114 |   include MenhirLib.IncrementalEngine.INCREMENTAL_ENGINE
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  Error: Unbound module MenhirLib
  make[2]: *** [Makefile.extr:117: cparser/pre_parser.cmi] Error 2
```
