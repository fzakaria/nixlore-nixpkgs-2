From: "PedroRegisPOAR" <PedroRegisPOAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: use correct variable to set meta.mainProgram
Date: Mon, 23 Oct 2023 22:00:38 +0000
Message-ID: <247955.c1776089839@nixpkgs.nixlore.dev>
In-Reply-To: <247955@nixpkgs.nixlore.dev>
References: <247955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247955#issuecomment-1776089839
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Were there any cases where `python3` was not correct? I don't think so.

Yes.

The python3Minimal one.


```bash
nix run github:NixOS/nixpkgs/nixpkgs-unstable#python3Minimal -- --version
```

Outputs:
```bash
Python 3.10.12
```

While with older nixpkgs version (before this merge):
```bash
nix run github:NixOS/nixpkgs/release-23.05#python3Minimal -- --version
```


Outputs:
```bash
error: unable to execute '/nix/store/rs24a32xmzdwd6frh42m4vac0vpg8rpj-python3-minimal-3.10.13/bin/python3-minimal': No such file or directory
```
