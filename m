From: "cbondurant" <cbondurant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to Build Qt5 Project
Date: Mon, 10 May 2021 12:15:40 +0000
Message-ID: <122444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122444
X-GitHub-Login: cbondurant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When attempting to build a basic Qt5 project using CMake as the build environment, CMake fails to properly configure Qt, returning the following error:
```CMake Error at /home/user/.nix-profile/lib/cmake/Qt5Gui/Qt5GuiConfigExtras.cmake:9 (message):
  Failed to find "GL/gl.h" in
  "/nix/store/s46sr1svmhsygsmp5rzy4ka4gply92nr-mesa-20.1.10-dev/include".
Call Stack (most recent call first):
  /home/user/.nix-profile/lib/cmake/Qt5Gui/Qt5GuiConfig.cmake:229 (include)
  /home/user/.nix-profile/lib/cmake/Qt5Widgets/Qt5WidgetsConfig.cmake:97 (find_package)
  /home/user/.nix-profile/lib/cmake/Qt5/Qt5Config.cmake:28 (find_package)
  CMakeLists.txt:16 (find_package)
```

**To Reproduce**
Steps to reproduce the behavior:
1. Install the Qt5.full and CMake packages
2. create a CMake file for Qt5 that matches the [Recommended on the Qt documentation](https://doc.qt.io/qt-5/cmake-get-started.html)
3. create a build folder, and enter it
4. run `cmake ..`

**Expected behavior**
cmake should be able to configure all dependancies and begin running build commands. 

**Additional context**
I know I have `GL/gl.h` on my system as I can find it with a `locate GL/gl.h` however it is in libglvnd, not mesa. 
I have also tried multiple times to install mesa driver packages and none of those have successfully added the files that Qt is attempting to find. 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.109, NixOS, 20.09.3786.a7ff7a57c96 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3786.a7ff7a57c96"`
 - channels(conner): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122444
