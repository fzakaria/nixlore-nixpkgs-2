From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma5: 5.26.1 -> 5.26.2
Date: Thu, 27 Oct 2022 05:47:38 +0000
Message-ID: <198010.c1293026101@nixpkgs.nixlore.dev>
In-Reply-To: <198010@nixpkgs.nixlore.dev>
References: <198010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198010#issuecomment-1293026101
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libkscreen build is failing with the version bump:

```
$ nix build .#plasma5Packages.libkscreen
CMake Error at /nix/store/77amv8csgx8rbjazd9g6qfk996sqab7z-extra-cmake-modules-5.99.0/share/ECM/modules/ECMPoQmTools.cmake:149 (find_package):
  Could not find a package configuration file provided by "Qt5LinguistTools"
  with any of the following names:

    Qt5LinguistToolsConfig.cmake
    qt5linguisttools-config.cmake

  Add the installation prefix of "Qt5LinguistTools" to CMAKE_PREFIX_PATH or
  set "Qt5LinguistTools_DIR" to a directory containing one of the above
  files.  If "Qt5LinguistTools" provides a separate development package or
  SDK, be sure it has been installed.
Call Stack (most recent call first):
  /nix/store/77amv8csgx8rbjazd9g6qfk996sqab7z-extra-cmake-modules-5.99.0/share/ECM/modules/ECMPoQmTools.cmake:242 (ecm_process_po_files_as_qm)
  CMakeLists.txt:74 (ecm_install_po_files_as_qm)
```
