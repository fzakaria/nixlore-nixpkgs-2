From: "akirak" <akirak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] melpaBuild: Update package-build
Date: Wed, 30 Dec 2020 12:54:26 +0000
Message-ID: <95865.c752555514@nixpkgs.nixlore.dev>
In-Reply-To: <95865@nixpkgs.nixlore.dev>
References: <95865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95865#issuecomment-752555514
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to test this change, but I built Emacs using the following expression, and `result/bin/emacs` successfully started and the package was available:

```nix
let
  pkgs = import ./default.nix {
    system = builtins.currentSystem;
  };
in
pkgs.emacsWithPackages (epkgs: [
  epkgs.org-ql
])
```
