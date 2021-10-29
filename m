From: "markstos" <markstos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 0.2.1 -> 0.5.2.1-1
Date: Fri, 29 Oct 2021 00:16:09 +0000
Message-ID: <117646.c954313692@nixpkgs.nixlore.dev>
In-Reply-To: <117646@nixpkgs.nixlore.dev>
References: <117646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117646#issuecomment-954313692
X-GitHub-Login: markstos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sddm` can be used as a reference for how an alternate directory can be used to load the `.desktop` files from:

 1. https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/services/x11/display-managers/sddm.nix#L5
 2. https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/services/x11/display-managers/sddm.nix#L61

Once the correct path has been calculated by the package, it can be used to patch the `res/config.ini` to set `wayland_sessions` to the correct path:

References:

  * https://github.com/nullgemm/ly/blob/b448fc97b2fea372dd10576df3403285fd8a073e/res/config.ini#L92
 * https://github.com/nullgemm/ly/blob/b448fc97b2fea372dd10576df3403285fd8a073e/src/config.c#L296

Also, an "option" should be added to enable the `ly` systemd service to be started at boot. 

This packaging attempt by @roosemberth was headed in the right direction: It sets up a custom path for the xsession files and writes out an updated default config file. Setting the path to the Wayland desktop files could be easily adapted. It also enables some basic options for enablement and configuration:

https://gitlab.com/roosemberth/dotfiles/-/blob/dc50bb9e36613cad6612c46decaa74ea087bd66f/nixos-config/modules/display-manager-ly.nix
