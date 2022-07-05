From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solaar: 1.1.3 -> 1.1.4 and clean up
Date: Tue, 05 Jul 2022 13:52:11 +0000
Message-ID: <180191.rc913824704@nixpkgs.nixlore.dev>
In-Reply-To: <180191.rc913774851@nixpkgs.nixlore.dev>
References: <180191@nixpkgs.nixlore.dev> <180191.rc913774851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180191#discussion_r913824704
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/solaar/default.nix b/pkgs/applications/misc/solaar/default.nix
> @@ -41,12 +43,9 @@ python3Packages.buildPythonApplication rec {
>    postInstall = ''
>      ln -s $out/bin/solaar $out/bin/solaar-cli
>  
> -    install -Dm444 -t $out/etc/udev/rules.d rules.d/*.rules
> +    install -Dm444 -t $udev/etc/udev/rules.d rules.d-uinput/*.rules

According to https://github.com/pwr-Solaar/Solaar/commit/a40b9efdcaf2c2362d46b7237b4d0b2baeb8c45d, the new udev rules contains an additional rule of `/dev/uinput`, which would hopefully fix an permission issue under wayland.
