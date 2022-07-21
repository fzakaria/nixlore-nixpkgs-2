From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build any nodePackages_latest package: ENOTCACHED
Date: Thu, 21 Jul 2022 19:10:00 +0000
Message-ID: <132456.c1191839100@nixpkgs.nixlore.dev>
In-Reply-To: <132456@nixpkgs.nixlore.dev>
References: <132456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132456#issuecomment-1191839100
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight Thanks. Unfortunately, that doesn't appear to work for `pnpm`, which I've tried to fix via an overlay using:

```nix
          {
            nodejs = final.nodejs-18_x;

            # Work around node2nix brokenness. See:
            # https://github.com/NixOS/nixpkgs/issues/132456#issuecomment-1191297625
            pnpm = final.nodejs.pkgs.pnpm.override {
              dontNpmInstall = true;
            };
          }
```

But `pnpm` still doesn't appear in the Nix shell where I use this overlay.
