From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix libglibutil, libgbinder and gbinder-python cross-compilation
Date: Sat, 11 Mar 2023 18:14:22 +0000
Message-ID: <218881.c1464970912@nixpkgs.nixlore.dev>
In-Reply-To: <218881@nixpkgs.nixlore.dev>
References: <218881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218881#issuecomment-1464970912
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed patchPhases to postPatch, and instead of sed used substituteInPlace

Please review now

You can test my work using:
```
nix build .#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.python3Packages.gbinder-python
nix build .#legacyPackages.aarch64-linux.python3Packages.gbinder-python
nix build .#legacyPackages.x86_64-linux.python3Packages.gbinder-python
```
