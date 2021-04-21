From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yubikeys not detected by default in KeePassXC 2.6.3
Date: Wed, 21 Apr 2021 01:28:43 +0000
Message-ID: <119984.c823708752@nixpkgs.nixlore.dev>
In-Reply-To: <119984@nixpkgs.nixlore.dev>
References: <119984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119984#issuecomment-823708752
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the yubikey udev rules within the keeypass package is not possible. KeePass is a Nix package, which means like all packages, it does not depend on NixOS, but rather only depends on Nixpkgs. On the other hand, `services.udev` is a NixOS module. NixOS modules can utilize Nix packages, but Nix packages cannot utilize NixOS modules. This is a significant difference between NixOS and other Linux distros, and it often trips people up.
