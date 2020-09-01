From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numworks: init udev rules and module
Date: Tue, 01 Sep 2020 06:27:31 +0000
Message-ID: <96831.rc480870651@nixpkgs.nixlore.dev>
In-Reply-To: <96831.patch.e5bb747c9d91@nixpkgs.nixlore.dev>
References: <96831@nixpkgs.nixlore.dev> <96831.patch.e5bb747c9d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96831#discussion_r480870651
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/numworks-udev-rules/default.nix b/pkgs/os-specific/linux/numworks-udev-rules/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "numworks-udev-rules";
> +  version = "unstable-2020-08-31";
> +
> +  udevRules = fetchurl {
> +    # let's pin the latest commit in the repo which touched the udev rules file
> +    url = "https://workshop.numworks.com/files/drivers/linux/50-numworks-calculator.rules";

Is that URL stable? If they touch the file, the hash is invalidated. Since this is just a two-line file, maybe it's better two just `echo` these two lines to a file in `installPhase` or perhaps just include the file in nixpkgs? (We do this already in `pkgs/os-specific/linux/wooting-udev-rules`.)
