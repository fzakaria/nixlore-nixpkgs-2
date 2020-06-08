From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] factorio-mods: generate from mod portal api
Date: Mon, 08 Jun 2020 12:06:36 +0000
Message-ID: <89799.patch.773bce1075ae@nixpkgs.nixlore.dev>
In-Reply-To: <89799@nixpkgs.nixlore.dev>
References: <89799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89799/commits/773bce1075ae3e296f5b85f2b22b492339466935
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/mods.json      | 253 +++++++++++++++++++++++++++++
 pkgs/games/factorio/mods.nix       | 224 +++----------------------
 pkgs/games/factorio/update-mods.sh |  34 ++++
 pkgs/games/factorio/utils.nix      |   4 +-
 4 files changed, 309 insertions(+), 206 deletions(-)
 create mode 100644 pkgs/games/factorio/mods.json
 create mode 100755 pkgs/games/factorio/update-mods.sh

diff --git a/pkgs/games/factorio/mods.json b/pkgs/games/factorio/mods.json
new file mode 100644
index 000000000000..f3959d3c7e4e
--- /dev/null
+++ b/pkgs/games/factorio/mods.json
@@ -0,0 +1,253 @@
+[
+  {
+    "name": "bobassembly",
+    "version": "0.18.5",
+    "src": {
+      "name": "bobassembly_0.18.5.zip",
+      "url": "https://mods.factorio.com//download/bobassembly/5ec96a30c15abe000ba19cdf",
+      "sha1": "py6papmqz360s871nvzv7d31adg6wy04"
+    },
+    "deps": [
+      "boblibrary"
+    ],
+    "optionalDeps": [
+      "bobplates"
+    ]
+  },
+  {
+    "name": "bobconfig",
+    "version": "0.14.0",
+    "src": {
+      "name": "bobconfig_0.14.0.zip",
+      "url": "https://mods.factorio.com//download/bobconfig/5a5f1ae6adcc441024d73e06",
+      "sha1": "k2icavmwws5pw62gs9gh6a3v3an3gkqs"
+    },
+    "deps": [],
+    "optionalDeps": []
+  },
+  {
+    "name": "bobelectronics",
+    "version": "0.18.1",
+    "src": {
+      "name": "bobelectronics_0.18.1.zip",
+      "url": "https://mods.factorio.com//download/bobelectronics/5e6aa8f2d1a668000ef958cf",
+      "sha1": "5dslfxfflb9lrxy5w8nknn99vmvprzad"
+    },
+    "deps": [
+      "boblibrary"
+    ],
+    "optionalDeps": [
+      "bobplates"
+    ]
+  },
+  {
+    "name": "bobenemies",
+    "version": "0.18.5",
+    "src": {
+      "name": "bobenemies_0.18.5.zip",
+      "url": "https://mods.factorio.com//download/bobenemies/5ec96a4f552ff2000d1b7027",
+      "sha1": "05v0lcgmy23q15djhs651g4q4m60yc5k"
+    },
+    "deps": [],
+    "optionalDeps": []
+  },
+  {
+    "name": "bobgreenhouse",
+    "version": "0.18.1",
+    "src": {
+      "name": "bobgreenhouse_0.18.1.zip",
+      "url": "https://mods.factorio.com//download/bobgreenhouse/5e98951a6bb914000bcc7c0c",
+      "sha1": "g3vsdr605hw2i2wrvzwb5lk9lrlynjrc"
+    },
+    "deps": [
+      "boblibrary"
+    ],
+    "optionalDeps": [
+      "bobplates"
+    ]
+  },
+  {
+    "name": "bobinserters",
+    "version": "0.18.4",
+    "src": {
+      "name": "bobinserters_0.18.4.zip",
+      "url": "https://mods.factorio.com//download/bobinserters/5edd6b670c4233000c076243",
+      "sha1": "5al5j71cb2v0hyc7r8bldvqi8jbrkvzj"
+    },
+    "deps": [],
+    "optionalDeps": []
+  },
+  {
+    "name": "boblibrary",
+    "version": "0.18.9",
+    "src": {
+      "name": "boblibrary_0.18.9.zip",
+      "url": "https://mods.factorio.com//download/boblibrary/5e9daef69e85eb000cee2549",
+      "sha1": "sgzjq2kp96qckwmy26f4mh0zs884702f"
+    },
+    "deps": [],
+    "optionalDeps": []
+  },
+  {
+    "name": "boblogistics",
+    "version": "0.18.9",
+    "src": {
+      "name": "boblogistics_0.18.9.zip",
+      "url": "https://mods.factorio.com//download/boblogistics/5eaaf2fe89f712000c87bcdb",
+      "sha1": "9n2m6jmyjq2dhi6c3n12c59l4q1gcxj6"
+    },
+    "deps": [
+      "boblibrary"
+    ],
+    "optionalDeps": [
+      "bobplates",
+      "bobinserters"
+    ]
+  },
+  {
+    "name": "bobmining",
+    "version": "0.18.1",
+    "src": {
+      "name": "bobmining_0.18.1.zip",
+      "url": "https://mods.factorio.com//download/bobmining/5e6aa97bd1a668000d4baea5",
+      "sha1": "nvafswxyzhllz2vhkd52d2gyg04nwi5r"
+    },
+    "deps": [
+      "boblibrary"
+    ],
+    "optionalDeps": [
+      "bobores",
+      "bobplates"
+    ]
+  },
+  {
+    "name": "bobmodules",
+    "version": "0.18.3",
+    "src": {
+      "name": "bobmodules_0.18.3.zip",
+      "url": "https://mods.factorio.com//download/bobmodules/5ec96a713cf12a000e056513",
+      "sha1": "9dn8y3s9n03jgfjrw2nvqrflik89b1h4"
+    },
+    "deps": [
+      "boblibrary"
+    ],
+    "optionalDeps": [
+      "bobplates",
+      "bobelectronics",
+      "DiscoScience"
+    ]
+  },
+  {
+    "name": "bobores",
+    "version": "0.18.3",
+    "src": {
+      "name": "bobores_0.18.3.zip",
+      "url": "https://mods.factorio.com//download/bobores/5ec96a823cf12a000b34fcb0",
+      "sha1": "dp8lsh6arkl7wysvkygwiycv2sajr4jc"
+    },
+    "deps": [
+      "boblibrary"
+    ],
+    "optionalDeps": []
+  },
+  {
+    "name": "bobplates",
+    "version": "0.18.8",
+    "src": {
+      "name": "bobplates_0.18.8.zip",
+      "url": "https://mods.factorio.com//download/bobplates/5ec96a9bc15abe000c94659e",
+      "sha1": "vyh086cfp6igiiq8a5nx0jnmgc434j5p"
+    },
+    "deps": [
+      "boblibrary"
+    ],
+    "optionalDeps": [
+      "bobores",
+      "bobenemies"
+    ]
+  },
+  {
+    "name": "bobpower",
+    "version": "0.18.6",
+    "src": {
+      "name": "bobpower_0.18.6.zip",
+      "url": "https://mods.factorio.com//download/bobpower/5ec96ab3552ff2000b2edbfc",
+      "sha1": "gh6sxlhl9d0l8iq867a44lbnga2blsix"
+    },
+    "deps": [
+      "boblibrary"
+    ],
+    "optionalDeps": [
+      "bobplates"
+    ]
+  },
+  {
+    "name": "bobrevamp",
+    "version": "0.18.5",
+    "src": {
+      "name": "bobrevamp_0.18.5.zip",
+      "url": "https://mods.factorio.com//download/bobrevamp/5ec96ac7552ff2000e291dea",
+      "sha1": "yvkfxwqvcc2lfns9h4dzhmfdx3h5cycq"
+    },
+    "deps": [
+      "boblibrary"
+    ],
+    "optionalDeps": [
+      "bobplates"
+    ]
+  },
+  {
+    "name": "bobtech",
+    "version": "0.18.3",
+    "src": {
+      "name": "bobtech_0.18.3.zip",
+      "url": "https://mods.factorio.com//download/bobtech/5e78fa88936116000e23eea5",
+      "sha1": "f64qsxcw4l97wyscv4xww1pmwga95l3y"
+    },
+    "deps": [
+      "boblibrary"
+    ],
+    "optionalDeps": [
+      "bobenemies",
+      "DiscoScience"
+    ]
+  },
+  {
+    "name": "bobtechsave",
+    "version": "0.14.2",
+    "src": {
+      "name": "bobtechsave_0.14.2.zip",
+      "url": "https://mods.factorio.com//download/bobtechsave/5a5f1ae6adcc441024d746e2",
+      "sha1": "swqiz9ywllg6xsfm5h2x832a84glb6xf"
+    },
+    "deps": [],
+    "optionalDeps": []
+  },
+  {
+    "name": "bobwarfare",
+    "version": "0.18.6",
+    "src": {
+      "name": "bobwarfare_0.18.6.zip",
+      "url": "https://mods.factorio.com//download/bobwarfare/5ec96addc15abe000d64428c",
+      "sha1": "3f0xlni5y1hwmgxx2zinqzpg33h02wgx"
+    },
+    "deps": [
+      "boblibrary"
+    ],
+    "optionalDeps": [
+      "bobplates",
+      "bobenemies"
+    ]
+  },
+  {
+    "name": "clock",
+    "version": "0.18.1",
+    "src": {
+      "name": "clock_0.18.1.zip",
+      "url": "https://mods.factorio.com//download/clock/5edd6b4c0c4233000b59f065",
+      "sha1": "c5granjd8sfx6f33a4wwzn7b13xqkd6s"
+    },
+    "deps": [],
+    "optionalDeps": []
+  }
+]
diff --git a/pkgs/games/factorio/mods.nix b/pkgs/games/factorio/mods.nix
index 5c9b4f0628a2..469a2b58b927 100644
--- a/pkgs/games/factorio/mods.nix
+++ b/pkgs/games/factorio/mods.nix
@@ -1,213 +1,29 @@
-# This file is here for demo purposes only, populated with a small sampling of
-# mods. It will eventually be replaced by a nixos-channel that will provide
-# derivations for most or all of the mods tracked through the official mod
-# manager site.
-{ stdenv, fetchurl
+{ stdenv
 , factorio-utils
 , allRecommendedMods ? true
 , allOptionalMods ? false
+, username ? ""
+, token ? "" # get/reset token at https://factorio.com/profile
 }:
+with builtins;
 with stdenv.lib;
 let
   modDrv = factorio-utils.modDrv { inherit allRecommendedMods allOptionalMods; };
-in
-rec {
-
-  bobassembly = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/bobassembly_0.13.0.zip"
-      ];
-      sha256 = "0c0m7sb45r37g882x0aq8mc82yhfh9j9h8g018d4s5pf93vzr6d1";
-    };
-    deps = [ boblibrary ];
-    optionalDeps = [ bobconfig ];
-    recommendedDeps = [ bobplates ];
-  };
-
-  bobconfig = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/bobconfig_0.13.1.zip"
-      ];
-      sha256 = "0z4kmggm1slbr3qiy5xahc9nhdffllp21n9nv5gh1zbzv72sb1rp";
-    };
-  };
-
-  bobelectronics = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/bobelectronics_0.13.1.zip"
-      ];
-      sha256 = "16sn5w33s0ckiwqxx7b2pcsqmhxbxjm2w4h4vd99hwpvdpjyav52";
-    };
-    deps = [ boblibrary ];
-    optionalDeps = [ bobconfig ];
-    recommendedDeps = [ bobplates ];
-  };
-
-  bobenemies = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/bobenemies_0.13.1.zip"
-      ];
-      sha256 = "1wnb5wsvh9aa3i9mj17f36ybbd13qima3iwshw60i6xkzzqfk44d";
-    };
-    optionalDeps = [ bobconfig ];
-  };
-
-  bobgreenhouse = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/bobgreenhouse_0.13.2.zip"
-      ];
-      sha256 = "1ql26875dvz2lqln289jg1w6yjzsd0x0pqmd570jffwi5m320rrw";
-    };
-    deps = [ boblibrary ];
-    optionalDeps = [ bobconfig ];
-    recommendedDeps = [ bobplates ];
-  };
-
-  bobinserters = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/bobinserters_0.13.3.zip"
-      ];
-      sha256 = "0nys9zhaw0v3w2xzrhawr8g2hcxkzdmyqd4s8xm5bnbrgrq86g9z";
-    };
-    deps = [ boblibrary ];
-    optionalDeps = [ bobconfig ];
-    recommendedDeps = [ ];
-  };
-
-  boblibrary = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/boblibrary_0.13.1.zip"
-      ];
-      sha256 = "04fybs626lzxf0p21jl8kakh2mddah7l9m57srk7a87jw5bj1zx8";
-    };
-  };
-
-  boblogistics = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/boblogistics_0.13.7.zip"
-      ];
-      sha256 = "0c91zmyxwsmyv6vm6gp498vb7flqlcyzkbp9s5q1651hpyd378hx";
-    };
-    deps = [ boblibrary ];
-    optionalDeps = [ bobconfig ];
-    recommendedDeps = [ bobplates ];
-  };
-
-  bobmining = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/bobmining_0.13.1.zip"
-      ];
-      sha256 = "1l7k3v4aizihppgi802fr5b8zbnq2h05c2bbsk5hds239qgxy80m";
-    };
-    deps = [ boblibrary ];
-    optionalDeps = [ bobconfig bobores bobplates ];
-  };
 
-  bobmodules = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/bobmodules_0.13.0.zip"
-      ];
-      sha256 = "0ggd2gc4s5sbld7gyncbzdgq8gc00mvxjcfv7i2dchcrdzrlr556";
-    };
-    deps = [ boblibrary ];
-    optionalDeps = [ bobconfig ];
-    recommendedDeps = [ bobplates bobassembly bobelectronics ];
-  };
+  mods = listToAttrs (
+    map
+      (v: {
+        inherit (v) name;
+        value = modDrv {
+          name = "${v.name}-${v.version}";
+          src = factorio-utils.fetchurlWithAuth (v.src // { inherit username token; });
+          deps = map (dep: mods."${dep}") v.deps;
+          optionalDeps = map (dep: mods."${dep}") v.optionalDeps;
+          # TODO: Add recommendedDeps
+        };
+      })
+      (fromJSON (readFile ./mods.json))
+  );
 
-  bobores = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/bobores_0.13.1.zip"
-      ];
-      sha256 = "1rri70655kj77sdr3zgp56whmcl0gfjmw90jm7lj1jp8l1pdfzb9";
-    };
-    deps = [ boblibrary ];
-    optionalDeps = [ bobconfig ];
-  };
-
-  bobplates = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/bobplates_0.13.2.zip"
-      ];
-      sha256 = "0iczpa26hflj17k84p4n6wz0pwhbbrfk86dgac4bfz28kqg58nj1";
-    };
-    deps = [ boblibrary ];
-    optionalDeps = [ bobconfig bobenemies ];
-    recommendedDeps = [ bobores bobtech ];
-  };
-
-  bobpower = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/bobpower_0.13.1.zip"
-      ];
-      sha256 = "18sblnlvprrm2vzlczlki09yj9lr4y64808zrwmcasf7470skar3";
-    };
-    deps = [ boblibrary ];
-    optionalDeps = [ bobconfig ];
-    recommendedDeps = [ bobplates ];
-  };
-
-  bobrevamp = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/bobrevamp_0.13.0.zip"
-      ];
-      sha256 = "0rkyf61clh8fjg72z9i7r4skvdzgd49ky6s0486xxljhbil4nxb7";
-    };
-    deps = [ boblibrary ];
-  };
-
-  bobtech = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/bobtech_0.13.0.zip"
-      ];
-      sha256 = "0arc9kilxzdpapn3gh5h8269ssgsjxib4ny0qissq2sg95gxlsn0";
-    };
-    deps = [ boblibrary ];
-    optionalDeps = [ bobenemies ];
-  };
-
-  bobtechsave = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/bobtechsave_0.13.0.zip"
-      ];
-      sha256 = "1vlv4sgdfd9ldjm8y79n95ms5k6x2i7khjc422lp9080m03v1hcl";
-    };
-  };
-
-  bobwarfare = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/bobwarfare_0.13.4.zip"
-      ];
-      sha256 = "07wzn16i4r0qjm41wfyl17rrhry2vrph08a0kq8w5iy6qcbqqfd3";
-    };
-    deps = [ boblibrary ];
-    optionalDeps = [ boblibrary bobplates ];
-    recommendedDeps = [ bobtech ];
-  };
-
-  clock = modDrv {
-    src = fetchurl {
-      urls = [
-        "https://f.xor.us/factorio-mods/clock_0.13.0.zip"
-      ];
-      sha256 = "0nflywbj6p2kz2w9wff78vskzljrzaf32ib56k3z456d9y8mlxfd";
-    };
-  };
-
-}
+in
+mods
diff --git a/pkgs/games/factorio/update-mods.sh b/pkgs/games/factorio/update-mods.sh
new file mode 100755
index 000000000000..4c0bfdf86ee5
--- /dev/null
+++ b/pkgs/games/factorio/update-mods.sh
@@ -0,0 +1,34 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p jq nix coreutils curl nix-prefetch-git
+set -eu -o pipefail
+
+# TODO:
+# - Filter for stable and experimental mods by factorio_version (in info_json) in releases.
+
+base_url="https://mods.factorio.com/"
+
+echo "Updating mods."
+
+cat mods.json | jq -r '.[].name' | sort | while read name; do
+    mod_json="$(curl -s https://mods.factorio.com/api/mods/${name}/full)"
+    version="$(jq -r '.releases[] | .version' <<< "$mod_json" | sort -V | tail -n1)"
+    echo "$name $version" 1>&2
+
+    release_json="$(jq -r ".releases[] | select(.version == \"${version}\")" <<< "$mod_json")"
+    sha1="$(nix-hash --to-base32 --type sha1 "$(jq -r '.sha1' <<< "$release_json")")"
+
+    dependencies="$(jq '.info_json' <<< "$release_json")"
+    deps="$(jq '.dependencies | map(split(" ")[0] | select(. != "base" and . != "?" and . != "(?)"))' <<< "$dependencies")"
+    optionalDeps="$(jq '.dependencies | map(select(.|startswith("? ")) | split(" ")[1])' <<< "$dependencies")"
+
+    jq "{
+        name: \"$name\",
+        version,
+        src: ({name: .file_name, url: (\"$base_url\" + .download_url), sha1: \"$sha1\"}),
+        deps: $deps,
+        optionalDeps: $optionalDeps
+    }" <<< "$release_json"
+done | jq -s . > mods.new.json
+mv mods.new.json mods.json
+
+echo "Update successful."
\ No newline at end of file
diff --git a/pkgs/games/factorio/utils.nix b/pkgs/games/factorio/utils.nix
index 0816a3161690..9dc0a47a1266 100644
--- a/pkgs/games/factorio/utils.nix
+++ b/pkgs/games/factorio/utils.nix
@@ -36,10 +36,10 @@ let
   '';
 in
 {
-  fetchurlWithAuth = { name, url, sha256, username, token }:
+  fetchurlWithAuth = { name, url, sha1 ? "", sha256 ? "", username, token }:
     stdenv.lib.overrideDerivation
       (fetchurl {
-        inherit name url sha256;
+        inherit name url sha1 sha256;
         curlOpts = [
           "--get"
           "--data-urlencode"
