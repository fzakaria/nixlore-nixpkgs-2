From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: 1.16.1 -> 1.16.2
Date: Sat, 05 Dec 2020 14:20:26 +0000
Message-ID: <105973.rc536785698@nixpkgs.nixlore.dev>
In-Reply-To: <105973.patch.93d74f6536c6@nixpkgs.nixlore.dev>
References: <105973@nixpkgs.nixlore.dev> <105973.patch.93d74f6536c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105973#discussion_r536785698
X-GitHub-Login: makefu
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

any reason not to use upstream generated binary? that way the chmod, rm,mkdir and ln commands would be come obsolete.
or is upstream bin/zigbee2mqtt symlink not working afterwards?
