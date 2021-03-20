From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo nixos-rebuild switch --upgrade: trollius-2.2.post1 not supported for interpreter python3.8
Date: Sat, 20 Mar 2021 12:22:34 +0000
Message-ID: <116950.c803301265@nixpkgs.nixlore.dev>
In-Reply-To: <116950@nixpkgs.nixlore.dev>
References: <116950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116950#issuecomment-803301265
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but but there is no Python Version that is supported by trollius and current APScheduler, so @rldp might have some strange customization that leads to this issue.

Maybe sth. like
```
nix-shell -p graphviz imagemagick
export NIXPKGS_ALLOW_BROKEN=1
nix-store -q --graph $(nix-instantiate -I nixos-config=./configuration.nix -E '(with import <nixpkgs/nixos> { }; system)') | dijkstra -da $(nix-instantiate -I nixos-config=./configuration.nix -E '(with import <nixpkgs/nixos> { }; pkgs.python38Packages.trollius)') | gvpr -c 'N[dist>1000.0]{delete(NULL, $)}' | dot -Tsvg | display
```
might provide some insight.
