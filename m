From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust: cannot determine cargoSha256
Date: Sun, 08 May 2022 08:15:06 +0000
Message-ID: <107070.c1120372429@nixpkgs.nixlore.dev>
In-Reply-To: <107070@nixpkgs.nixlore.dev>
References: <107070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107070#issuecomment-1120372429
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small comment regarding people encountering this message and just wanting to rebuild a package in an overlay: embedding the whole package definition (e.g. `mypackage = pkgs.rustPlatform.buildRustPackage { … }` instead of `mypackage = super.mypackage.overrideAttrs (old: rec { … })` and replacing the `cargoSha256 = "sha256-...";` with `cargoSha256 = "";` to get the new value works. Ugly, but it works.
