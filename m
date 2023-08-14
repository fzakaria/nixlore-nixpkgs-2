From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] biber{,-ms}: misc biber fixes
Date: Mon, 14 Aug 2023 16:25:16 +0000
Message-ID: <249108.c1677658200@nixpkgs.nixlore.dev>
In-Reply-To: <249108@nixpkgs.nixlore.dev>
References: <249108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249108#issuecomment-1677658200
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>        error: undefined variable 'LWPUserAgent'

I think I get the pattern: in `perl-packages.nix`, some packages are declared as aliases, e.g. `TestMore = self.TestSimple` and `LWPUserAgent = self.LWP`. Any idea why this causes an evaluation error?

Edit: it must be running with `config.allowAliases = false`. I'll make the necessary adjustments.
https://github.com/NixOS/nixpkgs/blob/25c37880ecac49691bfa4b5dcb3fc89ad80cb5b7/pkgs/top-level/perl-packages.nix#L28278-L28376
