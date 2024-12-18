From: "inmaldrerah" <inmaldrerah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Wed, 18 Dec 2024 01:52:07 +0000
Message-ID: <180175.c2550110662@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-2550110662
X-GitHub-Login: inmaldrerah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah just ran into it as well :( @inmaldrerah mind posting what's the best way to test your flake? I looked into it quickly but not 100% clear on how to plug in switch-to-configuration-ng.

That flake can be used by making an overlay over nixpkgs, ~disable `system.switch.enable`,~ and enable `system.switch.enableNg` in the `configuration.nix`.

Now I haven't been using my flake for a while, but still keep ~`system.switch.enable = false` and~ `system.switch.enableNg = true`, and I am no longer experiencing this problem on the unstable branch (until `a73246e2eef4c6ed172979932bc80e1404ba2d56`), for some reason.

Edit: I checked the code of `nixos/modules/system/activation/switchable-system.nix` and found that I don't have to disable `system.switch.enable` now, and `system.switch.enableNg = system.switch.enable (= true)` is now default.
