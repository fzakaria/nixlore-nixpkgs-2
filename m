From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Wed, 23 Feb 2022 04:36:25 +0000
Message-ID: <160289.c1048442974@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-1048442974
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've been running nix with this overlay since 5 days ago and i haven't gotten the same problem
```
      (self: super: {
        nixUnstable = super.nixUnstable.overrideAttrs (old: {
          src = super.fetchFromGitHub {
            owner = "nixos";
            repo = "nix";
            rev = "a768e85e2fb3b0500829bc42cdc137176481bedf";
            sha256 = "sha256-XtjveEPLGhHPh95+yequcLajtyCskSUTx+XZsP4UqA0=";
          };
          patches = (old.patches or [ ]) ++ [
            (super.fetchpatch {
              url = "https://github.com/NixOS/nix/commit/c3b942e0fc4777f9033f614b6b1f462c0f8c473e.patch";
              sha256 = "sha256-LQ5zkXwv1/3DoZz6CevyipdHTdxX7XlXv3nbmgGsngA=";
            })
          ];
        });
      })
```

updated https://github.com/NixOS/nixpkgs/pull/158455 to the newest nix commit to include the pr
