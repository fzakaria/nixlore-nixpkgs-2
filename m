From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam startup fails on missing `libpipewire-0.3.so.0` library
Date: Tue, 07 Sep 2021 00:28:03 +0000
Message-ID: <124308.c913911046@nixpkgs.nixlore.dev>
In-Reply-To: <124308@nixpkgs.nixlore.dev>
References: <124308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124308#issuecomment-913911046
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `steam` is installed in your user account via `nix-env`. 

`sudo nixos-rebuild switch --upgrade` only upgrades "declarative-style" packages referenced by your `configuration.nix`. It will not update packages installed via `nix-env`.

Do one of the following:

* If you want to manage steam declaratively, enable `steam` in your `configuration.nix`, for example, by setting `programs.steam.enable=true;` and then run `nix-env -e steam` to uninstall older versions installed via `nix-env`
* If you want to manage `steam` via `nix-env`, remember to periodically `nix-env -u` to upgrade those packages.

I recommend picking one strategy or the other exclusively for managing your packages.
