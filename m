From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcher: 1.5.86 -> 1.5.117
Date: Sat, 24 Apr 2021 00:32:44 +0000
Message-ID: <120334.rc619553371@nixpkgs.nixlore.dev>
In-Reply-To: <120334.patch.8f15019f1b9f@nixpkgs.nixlore.dev>
References: <120334@nixpkgs.nixlore.dev> <120334.patch.8f15019f1b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120334#discussion_r619553371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
> @@ -46,14 +45,13 @@ stdenv.mkDerivation rec {
> [...]
> -    sed -i "s|'lsblk'|'${util-linux}/bin/lsblk'|" tmp/node_modules/drivelist/js/lsblk/index.js
> -    sed -i "s|process.resourcesPath|'$out/share/${pname}/resources/'|" tmp/generated/gui.js
> -    ${nodePackages.asar}/bin/asar pack tmp opt/balenaEtcher/resources/app.asar
> -    rm -rf tmp
> +    sed -i 's|/usr/bin/pkexec|/usr/bin/pkexec", "/run/wrappers/bin/pkexec|' generated/gui.js
> +    sed -i 's|/bin/bash|${bash}/bin/bash|' generated/gui.js
> +    sed -i 's|"lsblk"|"${util-linux}/bin/lsblk"|' generated/gui.js
> +    sed -i "s|process.resourcesPath|'$out/share/${pname}/resources/'|" generated/gui.js

Please use one substituteInPlace instead.
