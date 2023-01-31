From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: codelite
Date: Tue, 31 Jan 2023 16:19:33 +0000
Message-ID: <180297.c1410676285@nixpkgs.nixlore.dev>
In-Reply-To: <180297@nixpkgs.nixlore.dev>
References: <180297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180297#issuecomment-1410676285
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed issue with gsettings-schemas:
```
codelite =  with gnome; with gsettings-desktop-schemas; (llvmPackages_15.stdenv.mkDerivation {
          name = "codelite";
          version = "2023-01-30";
          src = fetchFromGitHub {
            owner = "eranif";
            repo = "codelite";
            rev = "b1005a7d2b26552f48700a831f9cebebb46e2281";
            sha256 = "sha256-EwBug9ScSL97rqbNJoC/t9w1GYV9aR9b8UtfeNC4xiM=";
            fetchSubmodules = true;
          };
          nativeBuildInputs = [
            cmake
            pkg-config
            wrapGAppsHook
            which #required for cmake script
          ];
          buildInputs = [
            clang_14
            sqlite
            gsettings-desktop-schemas
            (wxGTK32.overrideAttrs (
              old: rec {
                version = "2023-01-29";
                src = fetchFromGitHub {
                  owner = "wxWidgets";
                  repo = "wxWidgets";
                  rev = "93c65513643a9e5c544d258d06006b449663249d";
                  hash = "sha256-aw74hFogG6ebOap23sKzq8dT7CL6YbqO1MW/sEndMZ8=";
                  fetchSubmodules = true;
                };
                configureFlags = [
                  "--disable-precomp-headers"
                  # This is the default option, but be explicit
                  "--disable-monolithic"
                  "--enable-mediactrl"
                  "--with-nanosvg"
                  "--with-opengl"
                ];
              }
              )
              )
              pcre
              gtk3
              lldb
              hunspell
            ];
            # Make '#include <hb.h>' Just Work.
            # Do clients expect to use '#include <harfbuzz/hb.h>'?
            NIX_CFLAGS_COMPILE = "-I${harfbuzz.dev}/include/harfbuzz";
            cmakeFlags = [
              "-DWITH_SFTP=0"
              "-DENABLE_SFTP=0"
              "-DUSE_CLANG=1"
              "-DCL_PREFIX=${placeholder "out"}"
            ];
            postPatch = ''
              sed 's/option(ENABLE_STATIC "Enable static build" ON)/option(ENABLE_STATIC "Enable static build" OFF)/g' -i ctags/CMakeLists.txt
              sed 's/set(LIBS -static)//g' -i ctags/CMakeLists.txt
              '';
            }
          );
```
