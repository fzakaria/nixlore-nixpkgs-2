From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't hardcode /nix/store (no rebuilds changes)
Date: Thu, 23 Mar 2023 18:43:42 +0000
Message-ID: <222766.c1481718161@nixpkgs.nixlore.dev>
In-Reply-To: <222766@nixpkgs.nixlore.dev>
References: <222766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222766#issuecomment-1481718161
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unnecessary for this pr but here's a useful command(s)
```sh
sudo mkdir -p /test-nix/var/nix && sudo chown --recursive $USER:$USER /test-nix

$(nix build --impure --expr 'with import <nixpkgs> { }; (nix.override { storeDir = "/test-nix/store"; stateDir = "/test-nix/var"; }).out' --no-link --print-out-paths)/bin/nix build ".#bash"
```
