From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.83.1 -> 7.84.0
Date: Wed, 29 Jun 2022 19:40:36 +0000
Message-ID: <179314.c1170412626@nixpkgs.nixlore.dev>
In-Reply-To: <179314@nixpkgs.nixlore.dev>
References: <179314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179314#issuecomment-1170412626
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-linux:
```
$ nixpkgs-review pr 179314 --package curl
...
error: Function called without required argument "epoxy" at /home/sikmir/.cache/nixpkgs-review/pr-179314-2/nixpkgs/pkgs/applications/misc/opencpn/default.nix:7, did you mean "poly" or "reproxy"?
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/k6c7z4syb0wwwad00jhakv12ygm3i2lg-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmp_jxh061o; }) failed to run, /tmp/tmp_jxh061o was stored inspection
https://github.com/NixOS/nixpkgs/pull/179314 failed to build
```
I wonder, why alias doesn't work there:
https://github.com/NixOS/nixpkgs/blob/020c74014b9e2fa905bb4059c979965816cd9118/pkgs/top-level/aliases.nix#L395
