From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord requires upgrade to 0.0.12
Date: Mon, 05 Apr 2021 14:55:20 +0000
Message-ID: <97828.c813437019@nixpkgs.nixlore.dev>
In-Reply-To: <97828@nixpkgs.nixlore.dev>
References: <97828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97828#issuecomment-813437019
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It feels like something like this would potentially work well, it manages a new nix profile where `Discord` is installed from `master` while running `update-discord`. `profilePath` needs to be created manually, `update-discord` may need to be run as `sudo` if the user is missing write permissions to `profilePath`, all of that can be addressed with better scripts. It does not currently create the desktop icon thing, it's probably easy to fix up.

```nix
{ stdenv
, writeShellScriptBin
, profilePath ? "/nix/var/nix/profiles/discord-in-a-profile/profile"
}:
stdenv.mkDerivation {
  pname = "discord-in-a-profile";
  version = "0.1.0";

  updater = writeShellScriptBin "update-discord" ''
    echo 'Installing or updating Discord'

    NIXPKGS_ALLOW_UNFREE=1 nix-env \
      --profile ${profilePath} \
      --install \
      --file https://github.com/NixOS/nixpkgs/archive/master.tar.gz \
      --attr discord
  '';

  runner = writeShellScriptBin "Discord" ''
    exec ${profilePath}/bin/Discord $@
  '';

  dontUnpack = true;

  installPhase = ''
    mkdir -p $out/bin

    cp $updater/bin/update-discord $out/bin/
    cp $runner/bin/Discord $out/bin/
  '';
}
```
