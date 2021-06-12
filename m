From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-power: init at 1.1.16
Date: Sat, 12 Jun 2021 17:51:28 +0000
Message-ID: <126656.rc650417553@nixpkgs.nixlore.dev>
In-Reply-To: <126656.patch.04d20258ea89@nixpkgs.nixlore.dev>
References: <126656@nixpkgs.nixlore.dev> <126656.patch.04d20258ea89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126656#discussion_r650417553
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-power/default.nix b/pkgs/os-specific/linux/system76-power/default.nix
> @@ -0,0 +1,33 @@
> +{ pkg-config, libusb1, dbus, lib, rustPlatform, fetchFromGitHub }:
> +
> +let
> +  version = "1.1.16";
> +  sha256 = "sha256-OtrhvUkNNgg6KlrqjwiBKL4zuQZBWevb0xgtSlEW2rQ=";
> +in rustPlatform.buildRustPackage {
> +  pname = "system76-power-${version}";

Just this please:

    pname = "system76-power";

`pname` shouldn't include the version.  `name` is the alternate attribute that does include the version, but `pname` is preferred now.
