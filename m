From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix the problem of forgotten `runHook {pre,post}*` calls
Date: Tue, 31 May 2022 13:28:05 +0000
Message-ID: <175605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175605
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

We advise to do

```nix
fooPhase = ''
  runHook preFoo

  put your commands here

  runHook postFoo
```

why not:

```nix
fooCommands = ''
  put your commands here
''
```

and have stdenv do the right thing?

This will save _a lot_ of nagging and presumably a bunch of frustration.

These identifiers have not yet been used in Nixpkgs.

The only similarity is with `buildCommand`, singular, which is the variable backing the `runCommand` function. Its purpose is to avoid the phases and simply do a thing.

**Metadata**

* homepage URL:
* source URL:
* license: mit, bsd, gpl2+ , ...
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175605
