From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: codelite
Date: Wed, 06 Jul 2022 01:42:00 +0000
Message-ID: <180297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180297
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
A free, open source, C/C++/PHP and JavaScript IDE

**Metadata**

* homepage URL: https://github.com/eranif/codelite
* source URL: https://github.com/eranif/codelite
* license: gpl2+
* platforms:  linux, bsd
```
llvmPackages_14.stdenv.mkDerivation {
          name = "codelite";
#          varsion = "2022-06-29";
          varsion = "2022-07-05";
          src = fetchFromGitHub {
            owner = "eranif";
            repo = "codelite";
#            rev = "dbb9d797ebd77bcfc84f7fc383287c4eedc2c844";
            rev = "4840d1df7ef40b6607267174d17f5ab92fe81531";
#            sha256 = "sha256-FzQUsH7PO7pNnAlo4jDcKIz/OsgOpjOK1Sdumd9h7W0=";
            sha256 = "sha256-nI/RbP71ZxvGZol8X+/lXeSXlKZ1DKVzH10vtIlBE6c=";
            fetchSubmodules = true;
          };
          nativeBuildInputs = [
            cmake
            pkg-config
            which #required for cmake script
          ];
          buildInputs = [
            clang_14
            sqlite
            (wxGTK31-gtk3.overrideAttrs (
              oldAttrs: rec {
                version = "3.1.6";
                src = fetchFromGitHub {
                  owner = "wxWidgets";
                  repo = "wxWidgets";
                  rev = "v${version}";
                  hash = "sha256-8dIItdu8cyYhPGbPuQ3hVsuZR5DA1wPydRaHcBJCHZw=";
                  fetchSubmodules = true;
                };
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
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180297
