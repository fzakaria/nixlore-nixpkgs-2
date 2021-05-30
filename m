From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libxml2.dev: cmake module doesn't have a correct LIBXML2_LIBRARY_DIR
Date: Sun, 30 May 2021 23:52:38 +0000
Message-ID: <125008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125008
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Anything that tries to find_package(libxml2 CONFIG) will fail.

```
# head -n 40 /nix/store/7xd3qxnfqd9gy2wxd5i4q2v4r9201imm-libxml2-2.9.12-dev/lib/cmake/libxml2/libxml2-config.cmake  | tail -n +25

get_filename_component(_libxml2_rootdir ${CMAKE_CURRENT_LIST_DIR}/../../../ ABSOLUTE)

set(LIBXML2_VERSION_MAJOR  2)
set(LIBXML2_VERSION_MINOR  9)
set(LIBXML2_VERSION_MICRO  12)
set(LIBXML2_VERSION_STRING "2.9.12")
set(LIBXML2_DEFINITIONS    "")
set(LIBXML2_INSTALL_PREFIX ${_libxml2_rootdir})
set(LIBXML2_INCLUDE_DIR    ${_libxml2_rootdir}/include/libxml2)
set(LIBXML2_LIBRARY_DIR    ${_libxml2_rootdir}/lib)

find_library(LIBXML2_LIBRARY NAMES xml2 HINTS ${LIBXML2_LIBRARY_DIR} NO_DEFAULT_PATH)
find_program(LIBXML2_XMLCATALOG_EXECUTABLE NAMES xmlcatalog HINTS ${_libxml2_rootdir}/bin NO_DEFAULT_PATH)
find_program(LIBXML2_XMLLINT_EXECUTABLE NAMES xmllint HINTS ${_libxml2_rootdir}/bin NO_DEFAULT_PATH)
```

**To Reproduce**

See #124948
https://hydra.nixos.org/build/143711114

cc @jtojnar for cmake expertise and d01a4e3fe99cdc9f4015e741edfd3c77a5d90a37

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125008
