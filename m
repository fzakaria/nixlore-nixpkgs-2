From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client fails to build on nixos-unstable
Date: Thu, 01 Apr 2021 03:00:28 +0000
Message-ID: <118173.c811602015@nixpkgs.nixlore.dev>
In-Reply-To: <118173@nixpkgs.nixlore.dev>
References: <118173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118173#issuecomment-811602015
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, something with Qt broke:

```
...
-- Found LIBCLOUDPROVIDERS: /nix/store/p4s8zwjfnyzj4p3nhfp0iwam3akjcwaq-libcloudproviders-0.3.1-dev/include/cloudproviders  
CMake Error at /nix/store/rnaf9x5rfx8s0in4rzn3f6mfmy1xabc9-qtwebengine-5.15.3-a059e74-dev/lib/cmake/Qt5WebEngineCore/Qt5WebEngineCoreConfig.cmake:97 (find_package):
  Could not find a configuration file for package "Qt5Quick" that is
  compatible with requested version "5.15.3".

  The following configuration files were considered but not accepted:

    /nix/store/0wq9q2iimmpwpfilqnkh49fxcrj24irj-qtdeclarative-5.15.2-dev/lib/cmake/Qt5Quick/Qt5QuickConfig.cmake, version: 5.15.2

Call Stack (most recent call first):
  /nix/store/rnaf9x5rfx8s0in4rzn3f6mfmy1xabc9-qtwebengine-5.15.3-a059e74-dev/lib/cmake/Qt5WebEngineWidgets/Qt5WebEngineWidgetsConfig.cmake:97 (find_package)
  /nix/store/yr5rh72v38dv3phshj24p3fg5fjrpdgc-qtbase-5.15.2-dev/lib/cmake/Qt5/Qt5Config.cmake:28 (find_package)
  src/CMakeLists.txt:7 (find_package)
...
```
