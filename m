From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Thu, 16 Nov 2023 14:18:42 +0000
Message-ID: <249464.c1814521440@nixpkgs.nixlore.dev>
In-Reply-To: <249464@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#issuecomment-1814521440
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> try `nix-shell --pure -I nixpkgs=/path/to/your/nixpkgs/clone/with/these/changes -p kicad`

That would result in a default kicad. Default kicad comes with no addons. Try this to obtain a pure nix shell with kicad and kikit:


```
nix-shell --pure -p 'let pkgs = (import ./. {}); in pkgs.kicad.override {addons=[pkgs.kicadAddons.kikit pkgs.kicadAddons.kikit-library];}'
```

To be clear, when that succeeds, you'd have a `./result/bin/kicad` that should have kikit included. You should also have a `./result/bin/pcbnew` that should work just fine, because of the magic of Nix.

Let us know, please.
