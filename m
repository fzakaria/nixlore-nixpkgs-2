From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloud-init module: adopt the settings format
Date: Sun, 14 May 2023 00:18:03 +0000
Message-ID: <229111.c1546774835@nixpkgs.nixlore.dev>
In-Reply-To: <229111@nixpkgs.nixlore.dev>
References: <229111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229111#issuecomment-1546774835
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm It seems like the default settings are not being applied with this. `/etc/cloud/cloud.cfg` just contains `{}`.

If I explicitly set options under `services.cloud-init.settings` those do make it into the file, but the defaults that you converted into settings format here are not being included:
https://github.com/NixOS/nixpkgs/blob/a3fe093364f627e621deb52e71071e59b14763a4/nixos/modules/services/system/cloud-init.nix#L94-L145

This is causing a boot delay and the message `Failed to start Wait for Network to be Configured.` with `services.cloud-init.network.enable` because it's not using `networkd` to configure networking.
