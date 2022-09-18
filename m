From: "JCapucho" <JCapucho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kicad fails to build on unstable
Date: Sun, 18 Sep 2022 14:53:34 +0000
Message-ID: <191805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191805
X-GitHub-Login: JCapucho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build kicad (tested on da6a05816e7fa5226c3f61e285ef8d9dfc868f3c)

### Build log

The relevant part of the build log is:

```
/build/source/include/gal/opengl/kiglew.h:53:14: error: #error "KICAD_USE_EGL must be defined since wxWidgets has been compiled with the EGL canvas"
   53 |             #error "KICAD_USE_EGL must be defined since wxWidgets has been compiled with the EGL canvas"
      |              ^~~~~
```

Complete build log is here:

https://gist.github.com/JCapucho/8ea9b13634acac8e96b92f2be20c80fd

### Additional context
Setting the `KICAD_USE_EGL` flag in the cmake build flags, solves the issue.

```
diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index aa5d9a7ade1..c8457fa4514 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -78,6 +78,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
     "-DCMAKE_SKIP_BUILD_RPATH=ON"
+    "-DKICAD_USE_EGL=ON"
   ]
   ++ optionals (withScripting) [
     "-DKICAD_SCRIPTING_WXPYTHON=ON"

```

### Notify maintainers

@evils @Kiwi 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.8, NixOS, 22.11 (Raccoon), 22.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/store/8s4q1xjnpkklhw3lgcxlvab9g6kln4qk-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191805
