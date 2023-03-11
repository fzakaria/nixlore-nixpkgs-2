From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: add git revisions to alpine git urls
Date: Sat, 11 Mar 2023 19:07:21 +0000
Message-ID: <220653.c1464986748@nixpkgs.nixlore.dev>
In-Reply-To: <220653@nixpkgs.nixlore.dev>
References: <220653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220653#issuecomment-1464986748
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the following now works
```
sudo mkdir -p /test-nix/var/nix && sudo chown --recursive $USER:$USER /test-nix

$(nix build --impure --expr 'with import <nixpkgs> { }; (nix.override { storeDir = "/test-nix/store"; stateDir = "/test-nix/var"; }).out' --no-link --print-out-paths)/bin/nix build ".#musl"
```
