From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoprobe-udev-rules: init at unstable-2023-01-31
Date: Tue, 31 Jan 2023 05:09:15 +0000
Message-ID: <213420.rc1091456050@nixpkgs.nixlore.dev>
In-Reply-To: <213420.rc1091329432@nixpkgs.nixlore.dev>
References: <213420@nixpkgs.nixlore.dev> <213420.rc1091329432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213420#discussion_r1091456050
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/picoprobe-udev-rules/default.nix b/pkgs/os-specific/linux/picoprobe-udev-rules/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +#   services.udev.packages = [ pkgs.picoprobe-udev-rules ];
> +
> +stdenv.mkDerivation rec {
> +  pname = "picoprobe-udev-rules";
> +  version = "0.0.1";
> +
> +  src = fetchurl {
> +    url = "https://probe.rs/files/69-probe-rs.rules";

I don't think so, at least not in the official repository.
EDIT: [A quick GitHub search](https://github.com/search?utf8=%E2%9C%93&q=69-probe-rs.rules&type=code) shows a few other attempts, all of them pulling directly from this website.
EDIT 2: [There's this file in OpenOCD repository](https://github.com/arduino/OpenOCD/blob/master/contrib/60-openocd.rules) but it's missing most of the adapter support.
