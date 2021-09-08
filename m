From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitlbee-plugins: use runCommandLocal instead of mkDerivation
Date: Wed, 08 Sep 2021 17:17:07 +0000
Message-ID: <134899.c915422911@nixpkgs.nixlore.dev>
In-Reply-To: <134899@nixpkgs.nixlore.dev>
References: <134899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134899#issuecomment-915422911
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the `bitlbee-facebook` plugin stopped working with this change.
I only used an overlay on my old working setup though so I can't say with absolute certainty this is broken. Warrants more testing at least though.

```
self: super: {
  bitlbee-plugins = (import (super.fetchFromGitHub {  #  owner = "Stunkymonkey";  #  repo = "nixpkgs";
    rev = "bitlbee-plugins-phases";
    sha256 = "10b68mad8qmq3hq8y3c4j3nvh0q2jw8bnqz4w0lhdhxbg48lirpf";
  }) {}).pkgs.bitlbee-plugins;

  bitlbee-facebook = super.bitlbee-facebook.overrideAttrs (oas: {
      src = super.fetchFromGitHub {        owner = "bitlbee";
        repo = "bitlbee-facebook";
        rev = "49ea312d98b0578b9b2c1ff759e2cfa820a41f4d";
        sha256 = "0zg1p9pyfsdbfqac2qmyzcr6zjibwdn2907qgc808gljfx8bfnmk";
      };
    });

  purple-matrix = super.callPackage
    ( { lib, stdenv, fetchFromGitHub, pkg-config, pidgin, json-glib
      , glib, http-parser, sqlite, olm, libgcrypt
      }:
      stdenv.mkDerivation rec {
        pname = "purple-matrix-unstable";
        version = "2019-06-06";
        src = fetchFromGitHub {
          owner = "matrix-org";
          repo = "purple-matrix";          rev = "4494ba22b479917f0b1f96a3019792d3d75bcff1";
          sha256 = "1gjm0z4wa5vi9x1xk43rany5pffrwg958n180ahdj9a7sa8a4hpm";
        };
        NIX_CFLAGS_COMPILE = builtins.toString [
          # glib-2.62 deprecations
          "-DGLIB_DISABLE_DEPRECATION_WARNINGS"
          # override "-O0 -Werror" set by build system          "-O3" "-Wno-error"        ];
        nativeBuildInputs = [ pkg-config ];
        buildInputs = [ pidgin json-glib glib http-parser sqlite olm libgcrypt ];

        makeFlags = [
          "PLUGIN_DIR_PURPLE=${placeholder "out"}/lib/purple-2"
          "DATA_ROOT_DIR_PURPLE=${placeholder "out"}/share"        ];

        buildFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ]; # fix build on darwin
        meta = with lib; {
          homepage = "https://github.com/matrix-org/purple-matrix";
          description = "Matrix support for Pidgin / libpurple";
          license = licenses.gpl2;          platforms = platforms.unix;
          maintainers = with maintainers; [ symphorien ];
        };
      }    ) {};
}
```
