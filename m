From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ovito: 3.0.0 -> 3.3.1
Date: Sun, 01 Nov 2020 19:25:29 +0000
Message-ID: <102250.c720138646@nixpkgs.nixlore.dev>
In-Reply-To: <102250@nixpkgs.nixlore.dev>
References: <102250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102250#issuecomment-720138646
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in all-packages, i would would just do `python = python3;`

What do you mean by this? This changeset does not touch all-packages ...

I guess you meant this, right? (in `pkgs/top-level/python-packages.nix` - included in 574c7d9)

``` patch
-  ovito = toPythonModule (pkgs.libsForQt5.callPackage ../development/python-modules/ovito { });
+  ovito = toPythonModule (pkgs.libsForQt5.callPackage ../development/python-modules/ovito { inherit python; });
```
