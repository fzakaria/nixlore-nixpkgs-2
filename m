From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autogen build possibly broken
Date: Mon, 01 Feb 2021 06:52:33 +0000
Message-ID: <111221.c770617846@nixpkgs.nixlore.dev>
In-Reply-To: <111221@nixpkgs.nixlore.dev>
References: <111221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111221#issuecomment-770617846
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took indirect hint from https://github.com/NixOS/nixpkgs/issues/106165 to deactivate my overlays first, then reinstalled, succeeded. So first:
```
cd ~/.config/nixpkgs/overlays
for name in *\.nix; do newname=${name%\.nix}.preinstall-deactivated-nix; mv $name $newname; done
```
(TODO Will have to figure out the offending overlay myself later or add the one mentioned in https://github.com/NixOS/nixpkgs/issues/106165)

Then i. e. (using pinning approach, https://nix.dev/reference/pinning-nixpkgs.html):

> NIX_PATH=nixpkgs=http://nixos.org/channels/nixos-20.09/nixexprs.tar.xz:home-manager=https://github.com/nix-community/home-manager/archive/release-20.09.tar.gz nix-shell --show-trace -E 'with import <nixpkgs> {}; mkShell { buildInputs = [ (callPackage ~/.config/nixpkgs/home-sources.nix {}).home-manager ]; }' --run "home-manager -b backup -f ~/.config/nixpkgs/home.nix switch"
([explanation](https://discourse.nixos.org/t/home-manager-installation-questions/7204/5))

succeeds !
