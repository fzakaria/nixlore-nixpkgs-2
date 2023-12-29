From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Seafile 10
Date: Fri, 29 Dec 2023 17:58:42 +0000
Message-ID: <249523.c1872248666@nixpkgs.nixlore.dev>
In-Reply-To: <249523@nixpkgs.nixlore.dev>
References: <249523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249523#issuecomment-1872248666
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I attempted to test this pr, but I just got some errors. I added this to my config:

This is probably related to your overlay definition. Please move this discussion to the forum, let's keep this thread focused on the PR itself.

FYI here is the module I use (flake based):
```nix
              ({
                disabledModules = [ "services/networking/seafile.nix" ];
                imports = [
                  "${seafpkgs}/nixos/modules/services/networking/seafile.nix"
                ];
                config = {
                  nixpkgs.overlays = [
                    (final: prev: {
                      seafile-server = seafpkgs.legacyPackages.${system}.seafile-server;
                      seahub = seafpkgs.legacyPackages.${system}.seahub;
                    })
                  ];
                };
              })
```
