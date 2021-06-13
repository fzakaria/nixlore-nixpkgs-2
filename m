From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd service execution environment lacks nix-shell
Date: Sun, 13 Jun 2021 02:26:41 +0000
Message-ID: <126723.c860140913@nixpkgs.nixlore.dev>
In-Reply-To: <126723@nixpkgs.nixlore.dev>
References: <126723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126723#issuecomment-860140913
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expected the systemd execution environment to have and be able to use `nix-shell`

Just as with everything else in the Nix world, you have to declare your dependencies explicitly. The easiest way in your case is probably to use the [`path` option](https://nixos.org/manual/nixos/stable/options.html#opt-systemd.services._name_.path) that is a list of packages that will be added to the `$PATH` variable of the unit (you’ll need to add `pkgs.nix`, since it is what provides `nix-shell`).

That is, assuming that you actually need to use `nix-shell` for some reason, e.g. this script is reused somewhere else. If that is not the case, then instead of using `nix-shell` you should just add the packages that your script needs to the `path` option and do away with `nix-shell` altogether.
