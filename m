From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wasmer: make cargoHash invariant to the Python version
Date: Sat, 23 Jan 2021 14:00:53 +0000
Message-ID: <110580.c766083988@nixpkgs.nixlore.dev>
In-Reply-To: <110580@nixpkgs.nixlore.dev>
References: <110580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110580#issuecomment-766083988
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I put in a wrong hash and tried building it with python 3.7, 3.8 and 3.9 I would get a different hash each time even before I used the python version in the dep.s

Putting in `fakeHash` (with this PR):

```
$ nix-build -A python37Packages.wasmer
  specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
     got:    sha256-Rq5m9Lu6kePvohfhODLMOpGPFtCh0woTsQY2TufoiNQ=
$ nix-build -A python38Packages.wasmer
  specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
     got:    sha256-Rq5m9Lu6kePvohfhODLMOpGPFtCh0woTsQY2TufoiNQ=
$ nix-build -A python39Packages.wasmer
  specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
     got:    sha256-Rq5m9Lu6kePvohfhODLMOpGPFtCh0woTsQY2TufoiNQ=
```

The Python version should have no influence on vendoring. If it had, it would be a bug in our `fetchCargoTarball`.
