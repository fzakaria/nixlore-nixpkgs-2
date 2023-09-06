From: "blueOkiris" <blueOkiris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Fightcade
Date: Wed, 06 Sep 2023 20:22:49 +0000
Message-ID: <253698.c1709050825@nixpkgs.nixlore.dev>
In-Reply-To: <253698@nixpkgs.nixlore.dev>
References: <253698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253698#issuecomment-1709050825
X-GitHub-Login: blueOkiris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to hack together something to throw into my configuration.nix for now:

```
let
    fightcade = pkgs.stdenv.mkDerivation rec {
        name = "fightcade";
        src = builtins.fetchTarball {
            url = "https://web.fightcade.com/download/Fightcade-linux-latest.tar.gz";
            sha256 = "0680q7j6lk13cd7kf2by029lxvbxr7hzh8g44pnm23ywfrfgh4qs";
        };
        buildPhase = ''
            mkdir -p $out/bin
            cp -ra *.sh $out/bin
            cp -ra *.desktop $out/bin
            cp -ra emulator/ $out/bin
            cp -ra fc2-electron/ $out/bin
            cp -ra ROMs/ $out/bin
            cp -ra fcade-upd $out/bin
        '';
        installPhase = ''
        '';
    };
```

But when trying to run `Fightcade2.sh`, it tries to modify itself, which obv it can't from the store, so that may be an issue when trying to create the package.

If you look in the flatpak yaml:

```
# A lot of things need to be symlinked to writable files. Fightcade
# expects to be able to write to files in its subdirectories,
# /app/fightcade/Fightcade is r/o in Flatpak.
```

Idk how you'd go about making this where it can modify itself, but that's one challenge to packaging Fightcade
