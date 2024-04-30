From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages: make meta.position point to the right location
Date: Tue, 30 Apr 2024 18:15:13 +0000
Message-ID: <114647.c2086381885@nixpkgs.nixlore.dev>
In-Reply-To: <114647@nixpkgs.nixlore.dev>
References: <114647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114647#issuecomment-2086381885
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears this has been resolved. The `lib.recursiveUpdate` in the Perl derivation has been removed and spot checking a few Perl packages all show the correct `meta.position`. Feel free to re-open if I'm incorrect.

```nix
nix-repl> legacyPackages.x86_64-linux.perl536Packages.locallib.meta.position
"/nix/store/i6qjbn14x8bb9s4wijwlhgzd1bgfr6sp-source/pkgs/top-level/perl-packages.nix:14356"
nix-repl> legacyPackages.x86_64-linux.perl536Packages.PerconaToolkit.meta.position
"/nix/store/i6qjbn14x8bb9s4wijwlhgzd1bgfr6sp-source/pkgs/development/perl-modules/Percona-Toolkit/default.nix:27"
```
