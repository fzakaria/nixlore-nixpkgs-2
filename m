From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: 5.15.2 -> 5.15.3
Date: Fri, 02 Apr 2021 11:54:00 +0000
Message-ID: <116724.c812498288@nixpkgs.nixlore.dev>
In-Reply-To: <116724@nixpkgs.nixlore.dev>
References: <116724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116724#issuecomment-812498288
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I noticed that `nextcloud-client` fails to build because it needs qtquickcontrols 5.15.3 and no earlier due to qtwebengine, very similar to what @dotlambda reported:

```
nextcloud-client> CMake Error at /nix/store/bfv70pjhrmpbxmavm7x20wzrdari48mw-qtwebengine-5.15.3-a059e74-dev/lib/cmake/Qt5WebEngineCore/Qt5WebEngineCoreConfig.cmake:97 (find_package):
nextcloud-client>   Could not find a configuration file for package "Qt5Quick" that is
nextcloud-client>   compatible with requested version "5.15.3".
nextcloud-client>   The following configuration files were considered but not accepted:
nextcloud-client>     /nix/store/lg0gwblna9njvb8alv8rhljqm52q85z0-qtdeclarative-5.15.2-dev/lib/cmake/Qt5Quick/Qt5QuickConfig.cmake, version: 5.15.2
nextcloud-client> Call Stack (most recent call first):
nextcloud-client>   /nix/store/bfv70pjhrmpbxmavm7x20wzrdari48mw-qtwebengine-5.15.3-a059e74-dev/lib/cmake/Qt5WebEngineWidgets/Qt5WebEngineWidgetsConfig.cmake:97 (find_package)
nextcloud-client>   /nix/store/5s812h9jxlqmwyx3x4abs74167hqnm8p-qtbase-5.15.2-dev/lib/cmake/Qt5/Qt5Config.cmake:28 (find_package)
nextcloud-client>   src/CMakeLists.txt:7 (find_package)
nextcloud-client> -- Configuring incomplete, errors occurred!
nextcloud-client> See also "/build/source/build/CMakeFiles/CMakeOutput.log".
```

Why did you update only qtwebengine and not all of qt5??
