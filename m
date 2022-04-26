From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clean up hardware-configuration.nix
Date: Tue, 26 Apr 2022 22:16:29 +0000
Message-ID: <170481.c1110304098@nixpkgs.nixlore.dev>
In-Reply-To: <170481@nixpkgs.nixlore.dev>
References: <170481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170481#issuecomment-1110304098
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue I see with the way `hardware-configuration.nix` is that by default, it will include unfree packages in `boot.extraModulePackages`. This means that there could be a case where some user is trying to install NixOS using only free packages and either has to:
* Enable unfree packages
* Allow the specific unfree packages in `hardware-configuration.nix`
* Disregard the warning at the top of `hardware-configuration.nix` and remove the unfree packages
* Force override `boot.extraModulePackages` in `configuration.nix` without the unfree packages

Since by default, unfree packages are not enabled on NixOS, it doesn't really make sense that unfree packages show up in `hardware-configuration.nix` without any form of user acknowledgment beforehand
