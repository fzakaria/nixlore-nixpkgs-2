From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latte-dock clicking on items does nothing
Date: Tue, 28 Feb 2023 11:36:03 +0000
Message-ID: <212828.c1448029907@nixpkgs.nixlore.dev>
In-Reply-To: <212828@nixpkgs.nixlore.dev>
References: <212828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212828#issuecomment-1448029907
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so after reading the suggested https://rski.github.io/2021/09/05/nix-debugging.html, I enabled and followed the instructions of the option https://search.nixos.org/options?channel=22.11&show=environment.enableDebugInfo&from=0&size=50&sort=relevance&type=packages&query=environment.enableDebugInfo
I have `environment.enableDebugInfo=true` and
```
  nixpkgs.config.packageOverrides = pkgs: {
    plasma-workspace = pkgs.plasma-workspace.overrideAttrs (oldAttrs: {
      separateDebugInfo = true;
    });
    libsForQt5.qt5.qtbase = pkgs.libsForQt5.qt5.qtbase.overrideAttrs (oldAttrs: {
      separateDebugInfo = true;
    });
  };
```
The part for plasma-workspace seems to work fine, but the one for qt5 givers this:
```
error: attribute 'callPackage' missing

       at /nix/store/dcgn9zbgmv3cfg44ja5ksklnvibvjnj5-nixos-22.11/nixos/pkgs/top-level/all-packages.nix:10407:14:

        10406|
        10407|   pinentry = libsForQt5.callPackage ../tools/security/pinentry { };
             |              ^
        10408|
(use '--show-trace' to show detailed location information)
```
