From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Implement two NixOS options to control the xdg-user-dirs in a better way
Date: Fri, 24 Mar 2023 15:25:28 +0000
Message-ID: <222904.c1482991146@nixpkgs.nixlore.dev>
In-Reply-To: <222904@nixpkgs.nixlore.dev>
References: <222904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222904#issuecomment-1482991146
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But I do not think the proposed module would be useful. `xdg-user-dirs` just does not allow you to configure the user dirs declaratively.

At best you could have a NixOS module with an option to the set the defaults:

- which would just be a thin wrapper around`environment.etc."xdg/user-dirs.defaults".text`

and make sure the `xdg-user-dirs-update` is run:

- add `pkgs.xdg-user-dirs` to `environment.systemPackages`,
- `/etc/xdg` from packages installed to `environment.systemPackages` is already linked to `/run/current-system/sw` by the [`environment.nix` module](https://github.com/NixOS/nixpkgs/blob/dda0967dce2f071b8f92232d431d84f1039cb870/nixos/modules/programs/environment.nix#L44).
- and possibly  another NixOS module for choosing an autostart file runner
