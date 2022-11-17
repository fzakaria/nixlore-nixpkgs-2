From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No PDF thumbnails in nautilus
Date: Thu, 17 Nov 2022 03:16:09 +0000
Message-ID: <200714.c1318003798@nixpkgs.nixlore.dev>
In-Reply-To: <200714@nixpkgs.nixlore.dev>
References: <200714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200714#issuecomment-1318003798
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PDF thumbnailing works for me on GNOME DE installed through NixOS configuration.

For a thumbnailer to be picked up, you need `${pkgs.gnome.evince}/share/thumbnailers/evince.thumbnailer` to be accessible from `$XDG_DATA_DIRS` environment variable.

On NixOS the `share` directory from the system profile is in `XDG_DATA_DIRS` by default so then `pkgs.gnome.evince` just needs to be added to `environment.systemPackages` NixOS option and `"share/thumbnailers"` to `environment.pathsToLink`.

It does not look like Home Manager has `pathsToLink` option so perhaps adding `pkgs.gnome.evince` to `home.packages` is sufficient.

Maybe make sure Nautilus has `share` directory of Home Manager’s profile in `XDG_DATA_DIRS` environment variable and `evince-thumbnailer` on `PATH`.
