From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: make it use SUID wrapped version of unix_ckpwd
Date: Fri, 28 Jan 2022 20:17:55 +0000
Message-ID: <156974.c1024605671@nixpkgs.nixlore.dev>
In-Reply-To: <156974@nixpkgs.nixlore.dev>
References: <156974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156974#issuecomment-1024605671
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vcunat 
> Confirmed. Rebuilding just `i3lock` fixes it for me.

In the meantime, here's the fix provided as an overlay:

``` nix
# some-overlay.nix
final: prev:
let
  patchedPkgs = import (builtins.fetchTarball {
    url = "https://github.com/nixos/nixpkgs/archive/ffdadd3ef9167657657d60daf3fe0f1b3176402d.tar.gz";
    sha256 = "1nrz4vzjsf3n8wlnxskgcgcvpwaymrlff690f5njm4nl0rv22hkh";
  }) {
    inherit (prev) system config;
    # inherit (prev) overlays;  # not sure
  };
  patchedPam = patchedPkgs.pam;
in {
  i3lock = prev.i3lock.override { pam = patchedPam; };
  # apply the same patch to other packages
}
```

(I was brought here due to a discussion in the HM matrix room)
