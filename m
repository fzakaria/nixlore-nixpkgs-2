From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nodePackages: Switch to 12.x and 14.x, continue #85764
Date: Sat, 30 May 2020 10:37:09 +0000
Message-ID: <89184.c636312206@nixpkgs.nixlore.dev>
In-Reply-To: <89184@nixpkgs.nixlore.dev>
References: <89184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89184#issuecomment-636312206
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak, yes @Mic92 is right, that would be something that has to be tackled in `node2nix` with, as there is already some abstraction over generating/converting [sha](https://github.com/svanderburg/node2nix/search?q=sha1&unscoped_q=sha1) sums.

Also i did the following to check the status:
```
tutnix ~/ws/nixpkgs-upstream (git) 6149df8fd095 U continue-pull-85764
% rg -o -c 'sha1' pkgs/development/node-packages/node-packages.nix
2342
tutnix ~/ws/nixpkgs-upstream (git) 6149df8fd095 U continue-pull-85764
% rg -o -c 'sha256' pkgs/development/node-packages/node-packages.nix
18
tutnix ~/ws/nixpkgs-upstream (git) 6149df8fd095 U continue-pull-85764
% rg -o -c 'sha512' pkgs/development/node-packages/node-packages.nix
3399
```
