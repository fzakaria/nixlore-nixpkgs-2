From: "yaymukund" <yaymukund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovimUtils: pass plugin config with plugin
Date: Tue, 01 Jun 2021 12:22:26 +0000
Message-ID: <120445.c852080550@nixpkgs.nixlore.dev>
In-Reply-To: <120445@nixpkgs.nixlore.dev>
References: <120445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120445#issuecomment-852080550
X-GitHub-Login: yaymukund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not know when nightly will be updated (see https://nixpk.gs/pr-tracker.html?pr=124785 to check where it is in the hydra pipeline) so in case anyone else needs an interim workaround, here's how I pulled only the neovim package from `master`:

```nix
# This is part of an overlay in my setup, but you can do this anywhere.
#
# Note: This may end up redownloading/compiling a bunch of stuff, so if
# that's a concern for you then proceed with caution. 
{ pkgs }:
  let
    neovim = (import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/master.tar.gz") {}).neovim;
  in
    neovim.override {
      configure.packages.my-plugins.start = [
        # ...
      ];
    }
```
Source: [Based on this reddit question](https://old.reddit.com/r/NixOS/comments/a3w67x/install_a_package_from_a_specific_version_of/eb9q19s/?context=3)
