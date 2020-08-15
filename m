From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.iterfzf: init at 0.5.0.20.0
Date: Sat, 15 Aug 2020 12:57:36 +0000
Message-ID: <94661.c674393556@nixpkgs.nixlore.dev>
In-Reply-To: <94661@nixpkgs.nixlore.dev>
References: <94661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94661#issuecomment-674393556
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build on macos 10.14 fails:

```
...
  Using pythonImportsCheckPhase
  Sourcing python-namespaces-hook
  Sourcing setuptools-check-hook
  Using setuptoolsCheckPhase
  unpacking sources
  unpacking source archive /nix/store/mjlkkiqkh4nq54gq2ls61gbmp7f45zfv-source
  source root is source
  setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
  patching sources
  /nix/store/ddm1y988d42mxmz62fzg8xz3ladxz8vq-stdenv-darwin/setup: eval: line 91: unexpected EOF while looking for matching `"'
```

edit: and it's quite right - there's a missing `"` in the `prePatch`, same failure on linux.
