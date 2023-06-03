From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud crashes with SIGSEGV on recent nixpkgs unstable
Date: Sat, 03 Jun 2023 13:04:21 +0000
Message-ID: <226339.c1574936664@nixpkgs.nixlore.dev>
In-Reply-To: <226339@nixpkgs.nixlore.dev>
References: <226339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226339#issuecomment-1574936664
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're doing:

```
imports = [
    ./that-file.nix
];
```

... then you'll have to change `config.environment.systemPackages` into just `environment.systemPackages` and, possibly, change `{ pkgs, lib }:` into `{ pkgs, lib, ... }:` - then the expression should work 🙂
