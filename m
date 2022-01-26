From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: 0.37 -> 0.39
Date: Wed, 26 Jan 2022 15:12:13 +0000
Message-ID: <152044.r863682277@nixpkgs.nixlore.dev>
In-Reply-To: <152044@nixpkgs.nixlore.dev>
References: <152044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152044#pullrequestreview-863682277
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looking at [changelog](https://gitlab.freedesktop.org/spice/spice-gtk/-/blob/v0.39/CHANGELOG.md),
- you need to remove the `pulse` meson flag (https://gitlab.freedesktop.org/spice/spice-gtk/-/merge_requests/33)
- capabilities seem to be set correctly in the [NixOS module](https://github.com/NixOS/nixpkgs/blob/8fb76a2ed5493898cf4e14cc2b9109d276f3be6e/nixos/modules/virtualisation/spice-usb-redirection.nix#L20) (https://gitlab.freedesktop.org/spice/spice-gtk/-/merge_requests/42) we might have actually switched to capabilities too early in https://github.com/NixOS/nixpkgs/pull/97826.
- but we will definitely need `-Dusb-acl-helper-dir=${placeholder "out"}/bin` meson flag since we rely on the ACL helper being on `PATH`. (https://gitlab.freedesktop.org/spice/spice-gtk/-/merge_requests/45)
- we might want to add wayland dependencies (https://gitlab.freedesktop.org/spice/spice-gtk/-/merge_requests/45) – perhaps they are propagated by something
