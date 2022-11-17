From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] dwarf-fortress: customisation improvements and updates
Date: Thu, 17 Nov 2022 00:11:14 +0000
Message-ID: <201568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201568
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See commits.

The update to DFHack 0.47.05-r7 requires some migration steps, see [release notes](https://github.com/DFHack/dfhack/releases/tag/0.47.05-r7).

Tested all versions of DFHack + the latest `dwarf-fortress-full`, on x86_64-linux.

Bonus: my [DFPlex](http://www.bay12forums.com/smf/index.php?topic=176070)-enabled derivation, using the changes from this PR.
dfplex.nix
```nix
dwarf-fortress-packages.dwarf-fortress_0_47_04.override (oldArgs: let
  dfplex = fetchFromGitHub {
    owner = "white-rabbit-dfplex";
    repo = "dfplex";
    rev = "52a7c0d8a9941dd52d7c6fa6606fcbe5c0780229";
    fetchSubmodules = true;
    hash = "sha256-UQP7TEcy0V1VG5gQWk/CusTz5QLE3QQC5LHLsh8Rqk4=";
  };
  dfhack = oldArgs.dfhack.overrideAttrs (o: {
    preConfigure = o.preConfigure or "" + ''
      ln -s ${dfplex}/server plugins/dfplex
      echo 'add_subdirectory(dfplex)' > plugins/CMakeLists.custom.txt
    '';
    nativeBuildInputs = o.nativeBuildInputs or [] ++ [ boost16x ];
  });
  webPort = 8042;
  webSocketPort = 4321;
in {
  enableTextMode = true;
  enableTruetype = false;
  enableSound = false;
  enableIntro = false;
  enableDFHack = true;
  inherit dfhack;
  extraPackages = [
    (writeTextDir "dfhack.init" ''
      enable dfplex
    '')
    (concatTextFile {
      name = "config.js";
      destination = "/hack/www/config.js";
      files = [ "${dfhack}/hack/www/config.js" (builtins.toFile "config-custom.js" ''
        config.tiles = "Curses.png";
        config.text = "Curses.png";
        config.overworld = "Curses.png";
      '') ];
    })
  ];
  settings = {
    d_init.AUTOSAVE = "SEASONAL";
    dfplex = {
      PORT = webSocketPort;
      STATICPORT = webPort;
      MULTIPLEXKEY = 0;
    };
    announcements = let
      don'tPause = "A_D:D_D";
    in {
      BIRTH_CITIZEN = don'tPause;
      MOOD_BUILDING_CLAIMED = don'tPause;
      ARTIFACT_BEGUN = don'tPause;
    };
  };
})
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201568
base-commit: 54be84c3ac0122c2b2272fc68a9015304bc0bb73
