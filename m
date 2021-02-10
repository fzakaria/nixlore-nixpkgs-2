From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [20.09] Staging
Date: Wed, 10 Feb 2021 18:33:00 +0000
Message-ID: <112373.c776920896@nixpkgs.nixlore.dev>
In-Reply-To: <112373@nixpkgs.nixlore.dev>
References: <112373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112373#issuecomment-776920896
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytorch is now failing on wendy and ike with

```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: torch
/nix/store/ncs78c8ip7h8ckbj2a6i5iq3xkxsj9jn-python-imports-check-hook.sh/nix-support/setup-hook: line 9: 44826 Illegal instruction     (core dumped) /nix/store/33abxyajzdaggfbcrxzzpslc4582r84l-python3-3.7.9/bin/python3.7 -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ["pythonImportsCheck"].split()))'
```

This might be caused by the openblas update, because it is a library of highly optimized procedures which may cause a bug like this. On the other hand, it can be triggered by unreproducible builds like

> Using -march=native enables all instruction subsets supported by the local machine (hence the result might not run on different machines)

which could happen anywhere.

Unless someone has any better ideas we'll have to revert the openblas update.
