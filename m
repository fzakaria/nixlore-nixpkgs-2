From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: atlas - A database toolkit
Date: Wed, 07 Jun 2023 11:26:55 +0000
Message-ID: <197774.c1580589795@nixpkgs.nixlore.dev>
In-Reply-To: <197774@nixpkgs.nixlore.dev>
References: <197774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197774#issuecomment-1580589795
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to get the existing Atlas PR to build on Darwin with the following `postPatch` addition.

```nix
postPatch = ''
  # Calls 'sed', which is 'gnused' in the darwin stdenv, making it compatible with the 'linux' code path.
  # Error: sed: -e expression #1, char 1: unknown command: `.'
  substituteInPlace cmd/atlas/internal/cmdapi/migrate_test.go \
    --replace 'if runtime.GOOS == "darwin" {' 'if runtime.GOOS == "disabled" {'

  # Requires network access.
  # Error: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
  substituteInPlace cmd/atlas/internal/cmdapi/vercheck/vercheck_test.go \
    --replace 'TestVerCheck' 'SkipTestVerCheck' \
    --replace 'TestState' 'SkipTestState' \
'';
```
