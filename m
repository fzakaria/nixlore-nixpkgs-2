From: "jeeger" <jeeger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printer is not recognized when SANE is enabled
Date: Mon, 28 Feb 2022 10:43:05 +0000
Message-ID: <147217.c1054122677@nixpkgs.nixlore.dev>
In-Reply-To: <147217@nixpkgs.nixlore.dev>
References: <147217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147217#issuecomment-1054122677
X-GitHub-Login: jeeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!
Yes. From  my understanding of [the source](https://github.com/NixOS/nixpkgs/blob/ab7314cb320d9cb7db0688d0f84b3c6b705a3094/pkgs/applications/graphics/sane/backends/default.nix#L85), `sane-backends` generates udev rules for every "scanner" device that changes the group permissions of `/dev/bus/usb` device nodes to "scanner". This does not work for multifunction devices, as Cups expects device nodes to be accessible via the "lp" group. I've created a quick fix for this by overriding the `sane-backends` derivation to delete its udev rules. 
Note that SANE is set up for device nodes being owned by the `lp` group (seems to be implied by [this](https://github.com/NixOS/nixpkgs/blob/ab7314cb320d9cb7db0688d0f84b3c6b705a3094/nixos/modules/services/hardware/sane.nix#L55).
I've worked around this by overriding sane backends to delete the udev rules:

```
      sane-backends = super.sane-backends.overrideAttrs (oldAttrs: rec {
        postInstall =
          with pkgs.lib;
          let
            alreadyPresent = hasInfix "# delete udev rules" oldAttrs.postInstall;
          in
            oldAttrs.postInstall + optionalString (!alreadyPresent) ''
              rm $out/etc/udev/rules.d/49-libsane.rules # delete udev rules
            '';
      });
```

This is a temporary fix, but I don't know what the "proper" way to do this would be.
