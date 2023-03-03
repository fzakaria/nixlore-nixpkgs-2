From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: No HDMI console output after upgrade from 21.11 ceaca998029
Date: Fri, 03 Mar 2023 13:45:21 +0000
Message-ID: <179701.c1453554777@nixpkgs.nixlore.dev>
In-Reply-To: <179701@nixpkgs.nixlore.dev>
References: <179701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179701#issuecomment-1453554777
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think you need `users.users.root.initialHashedPassword = "";`!

This is defined [here](https://github.com/NixOS/nixpkgs/blob/6176bd563006122937e76c3cf253ba06595c5065/nixos/modules/profiles/installation-device.nix#L40) (and the nixos user [here](https://github.com/NixOS/nixpkgs/blob/6176bd563006122937e76c3cf253ba06595c5065/nixos/modules/profiles/installation-device.nix#L32)).

 That's my bad, it looks like what we really wanted was https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/sd-card/sd-image-aarch64-installer.nix, which imports https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/sd-card/sd-image-aarch64.nix.
