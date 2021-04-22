From: "RonanMacF" <RonanMacF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite Recursion limit installing neovim
Date: Thu, 22 Apr 2021 10:02:37 +0000
Message-ID: <120096.c824708927@nixpkgs.nixlore.dev>
In-Reply-To: <120096@nixpkgs.nixlore.dev>
References: <120096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120096#issuecomment-824708927
X-GitHub-Login: RonanMacF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should file an issue on the neovim nightly overlay. Where are you adding the overlay? I recently changed it to wrap the neovim flake in contrib which may be causing issues for some (it works fine on my system fwiw)

Ah I was using the an earlier version of your repo which was set up as follows in overlays/
```
import (builtins.fetchTarball {
  url = https://github.com/mjlbach/neovim-nightly-overlay/archive/master.tar.gz;
 })
```
Using the recommended code in `home.nix` makes it build. Thanks
