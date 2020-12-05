From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: 1.16.1 -> 1.16.2
Date: Sat, 05 Dec 2020 16:43:21 +0000
Message-ID: <105973.rc536820375@nixpkgs.nixlore.dev>
In-Reply-To: <105973.rc536785698@nixpkgs.nixlore.dev>
References: <105973@nixpkgs.nixlore.dev> <105973.rc536785698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105973#discussion_r536820375
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zigbee2mqtt/default.nix b/pkgs/servers/zigbee2mqtt/default.nix
> @@ -3,14 +3,15 @@ let
> [...]
>    postInstall = ''
>      sed -i '1s;^;#!/usr/bin/env node\n;' $out/lib/node_modules/zigbee2mqtt/index.js
> -    chmod +x $out/lib/node_modules/zigbee2mqtt/index.js
> +    chmod +x $out/lib/node_modules/zigbee2mqtt/cli.js
> +    rm -rf $out/bin
>      mkdir $out/bin
> -    ln -s $out/lib/node_modules/zigbee2mqtt/index.js $out/bin/zigbee2mqtt
> +    ln -s $out/lib/node_modules/zigbee2mqtt/cli.js $out/bin/zigbee2mqtt

Good point. I [removed the `postInstall` completely](https://github.com/NixOS/nixpkgs/commit/b1776410b3c7ccaa6a3476e1bc5ea87cb4312882) and the NixOS test is running just fine.
