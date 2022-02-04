From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Fri, 04 Feb 2022 15:27:41 +0000
Message-ID: <139075.c1030092379@nixpkgs.nixlore.dev>
In-Reply-To: <139075@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#issuecomment-1030092379
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `options` module argument contains info about which modules contribute to config values.

`nix repl '<nixpkgs>'`
```
nix-repl> s = (pkgs.nixos { }).options.nix.settings

nix-repl> :p lib.zipListsWith lib.nameValuePair s.files s.definitions        
[ { name = "/home/user/h/nixpkgs/nixos/modules/services/misc/nix-daemon.nix"; value = { substituters = [ "https://cache.nixos.org/" ]; system-features = { _type = "override"; content = [ "nixos-test" "benchmark" "big-parallel" "kvm" ]; priority = 1000; }; trusted-public-keys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ]; }; } { name = "/home/user/h/nixpkgs/nixos/modules/services/misc/nix-daemon.nix"; value = { builders = null; }; } { name = "/home/user/h/nixpkgs/nixos/modules/services/misc/nix-daemon.nix"; value = { sandbox-fallback = false; }; } ]

```
You'll probably want to use your own config instead of `pkgs.nixos { }` which is an empty/default configuration except for `nixpkgs.pkgs`.
