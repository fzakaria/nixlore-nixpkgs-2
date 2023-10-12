From: "timlinux" <timlinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QGIS build fails with exiv 2.0.8
Date: Thu, 12 Oct 2023 22:24:13 +0000
Message-ID: <260780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260780
X-GitHub-Login: timlinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

It seems exiv has been upgraded upstream to 2.0.8 in unstable and it causes a build failure in QGIS.

https://search.nixos.org/packages?channel=unstable&show=exiv2&from=0&size=50&sort=relevance&type=packages&query=exiv

See https://github.com/qgis/QGIS/issues/53700 where the same issue was reported for ArchLinux users.

Steps to reproduce the behavior:
1. build either ltr or latest packages
```
 -Wno-deprecated-copy -O3 -DNDEBUG -fPIC -fvisibility=hidden -fPIC -MD -MT src/core/CMakeFiles/qgis_core.dir/raster/qgsexiftools.cpp.o -MF src/core/CMakeFiles/qgis_core.dir/raster/qgsexiftools.cpp.o.d -o src/core/CMakeFiles/qgis_core.dir/raster/qgsexiftools.cpp.o -c /build/source/src/core/raster/qgsexiftools.cpp
/build/source/src/core/raster/qgsexiftools.cpp: In function 'QVariant decodeXmpData(const QString&, Exiv2::XmpData::const_iterator&)':
/build/source/src/core/raster/qgsexiftools.cpp:69:40: error: 'const class Exiv2::Xmpdatum' has no member named 'toLong'
   69 |         val = QVariant::fromValue( it->toLong() );
      |                                        ^~~~~~
/build/source/src/core/raster/qgsexiftools.cpp:83:60: error: 'const class Exiv2::Xmpdatum' has no member named 'toLong'
   83 |         val = QVariant::fromValue( static_cast< int >( it->toLong() ) );
      |                                                            ^~~~~~
/build/source/src/core/raster/qgsexiftools.cpp: In function 'QVariant decodeExifData(const QString&, Exiv2::ExifData::const_iterator&)':
/build/source/src/core/raster/qgsexiftools.cpp:185:40: error: 'const class Exiv2::Exifdatum' has no member named 'toLong'
  185 |         val = QVariant::fromValue( it->toLong() );
      |                                        ^~~~~~
/build/source/src/core/raster/qgsexiftools.cpp:199:60: error: 'const class Exiv2::Exifdatum' has no member named 'toLong'
  199 |         val = QVariant::fromValue( static_cast< int >( it->toLong() ) );
      |                                                            ^~~~~~
[2003/9833] Building CXX object src/core/CMakeFiles/qgis_core.dir/project/qgsmapviewsmanager.cpp.o
[2004/9833] Building CXX object src/core/CMakeFiles/qgis_core.dir/raster/qgsrasterblock.cpp.o
```
### Expected behavior
Build should complete without error.

### Screenshots
n/a

### Additional context
n/a

### Notify maintainers

@imincik

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11pre532072.81e8f48ebdec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(timlinux): `"nixos-unstable"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260780
