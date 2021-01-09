From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libinput: Make every option optional
Date: Sat, 09 Jan 2021 22:32:49 +0000
Message-ID: <107676.c757377384@nixpkgs.nixlore.dev>
In-Reply-To: <107676@nixpkgs.nixlore.dev>
References: <107676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107676#issuecomment-757377384
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you know how this could affect Wayland compositors using libinput, e.g. sway?

@kisik21 Shouldn't affect Wayland, since Wayland doesn't use Xorg.conf AFAIK. SwayWM for example uses its own completely custom configuration file for input devices: https://github.com/swaywm/sway/wiki#input-configuration.

> Can you explain how can I maybe test it on my system, what settings could I try to tweak to see if there's a useful difference in behavior there, or maybe bugs?

Well, the easiest way I found to test modules is something like this:

```nix
{ ... }:

let
  libinputModuleRefactor = fetchTarball {
    url = "https://github.com/thiagokokada/nixpkgs/archive/a27a2ff9a3605a9ddc740a3c3fa3d51392fde040.tar.gz";
    sha256 = "..."; # get the correct SHA for commit
  };
in {
  imports = [
    "${libinputModuleRefactor}/nixos/modules/services/x11/hardware/libinput.nix"
  ];

  disabledModules = [
    "services/x11/hardware/libinput.nix"
  ];

  xserver.libinput.enable = true;
  # Set some custom X config here so you can test the changes too.
  # This comment may help: https://github.com/NixOS/nixpkgs/pull/107676#issuecomment-752844528
}
```

Maybe there is someway easier to test this (for example, I can try to write some tests if this would make the review easier), but this is what I found the easiest way to test it.
