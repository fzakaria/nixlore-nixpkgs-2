From: "yeetpro420" <yeetpro420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wofi-1.2.1 crashes under sway-1.5.1
Date: Mon, 16 Nov 2020 18:19:43 +0000
Message-ID: <103820.c728238777@nixpkgs.nixlore.dev>
In-Reply-To: <103820@nixpkgs.nixlore.dev>
References: <103820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103820#issuecomment-728238777
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

already fixed in #103701

you can use this temporarily as an overlay
```nix
      wofi = super.wofi.overrideAttrs (old: rec {
        version = "1.2.3";
        src = super.fetchhg {
          url = "https://hg.sr.ht/~scoopta/wofi";
          rev = "v${version}";
          sha256 = "0glpb2gf5n78s01z3rn614ak8ibxhfr824gy6xlljbxclgds264i";
        };
      });
```
