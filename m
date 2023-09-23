From: "spl3g" <spl3g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: options.json.drv (no mistune BaseRenderer)
Date: Sat, 23 Sep 2023 18:25:39 +0000
Message-ID: <256705.c1732382051@nixpkgs.nixlore.dev>
In-Reply-To: <256705@nixpkgs.nixlore.dev>
References: <256705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256705#issuecomment-1732382051
X-GitHub-Login: spl3g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, mistune is used for something like offline NixOS wiki pages. So you can't really uninstall it.
You can also find it in the installer.nix file:
```nix
          # The test cannot access the network, so any packages we
          # need must be included in the VM.
          system.extraDependencies = with pkgs; [
            bintools
            brotli
            brotli.dev
            brotli.lib
            desktop-file-utils
            docbook5
            docbook_xsl_ns
            kbd.dev
            kmod.dev
            libarchive.dev
            libxml2.bin
            libxslt.bin
            nixos-artwork.wallpapers.simple-dark-gray-bottom
            ntp
            perlPackages.ListCompare
            perlPackages.XMLLibXML
            python3Minimal
            # make-options-doc/default.nix
            (let
                self = (pkgs.python3Minimal.override {
                  inherit self;
                  includeSiteCustomize = true;
                });
              in self.withPackages (p: [ p.mistune ]))
            shared-mime-info
            sudo
            texinfo
            unionfs-fuse
            xorg.lndir

            # add curl so that rather than seeing the test attempt to download
            # curl's tarball, we see what it's trying to download
            curl
          ]
```
But i'm not sure.
