From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: imagemagick: configure options not available
Date: Fri, 14 May 2021 04:48:39 +0000
Message-ID: <122889.c841003306@nixpkgs.nixlore.dev>
In-Reply-To: <122889@nixpkgs.nixlore.dev>
References: <122889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122889#issuecomment-841003306
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A work around is to build without multiple outputs:
```
nix-shell -I nixpkgs=channel:nixpkgs-unstable -p 'php.withExtensions ({ enabled, all }: enabled ++ [ (all.imagick.override rec { imagemagick = pkgs.imagemagick.overrideAttrs (old: { outputs = ["out"]; postInstall = builtins.replaceStrings [ "$dev" ] [ "$out" ] old.postInstall; }) // { dev = imagemagick; }; }) ])' --pure --run "php -r 'var_dump(Imagick::getConfigureOptions());'"
```

Wiring libraries to the config file that contains references to the documentation will defeat the purpose of multiple outputs.
