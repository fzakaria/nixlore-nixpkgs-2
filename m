From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lm4tools: mark as broken on Windows when *not* doing a static build
Date: Sat, 28 May 2022 00:46:20 +0000
Message-ID: <175052.patch.fe9e25a11aa7@nixpkgs.nixlore.dev>
In-Reply-To: <175052@nixpkgs.nixlore.dev>
References: <175052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175052/commits/fe9e25a11aa7511ff663aa73c6d396d025d781dd
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This:
```nix
(import ./. {
    crossSystem = (import ./. {}).lib.systems.examples.mingwW64
        // { isStatic = true; }
    ;
}).lm4tools.tests
```
is fine

but this is not:
```nix
(import ./. {}).pkgsCross.mingwW64.lm4tools.tests
```

For the latter wine complains with:
```
0024:err:module:import_dll Library libusb-1.0.dll (which is needed by L"Z:\\nix\\store\\q07favlimqpmi48g48bbw0wyy1fvn2ar-lm4tools-x86_64-w64-mingw32-0.1.3\\bin\\lm4flash.exe") not found
0024:err:module:LdrInitializeThunk Importing dlls for L"Z:\\nix\\store\\q07favlimqpmi48g48bbw0wyy1fvn2ar-lm4tools-x86_64-w64-mingw32-0.1.3\\bin\\lm4flash.exe" failed, status c0000135
```

---

win-dll-link is supposed to take care of symlinking `libusb1.dll` for
us; the issue is that the `libusb1` build does not seem to produce a DLL
---
 pkgs/development/embedded/lm4tools/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/embedded/lm4tools/default.nix b/pkgs/development/embedded/lm4tools/default.nix
index c8b87322d827..08240219f7ee 100644
--- a/pkgs/development/embedded/lm4tools/default.nix
+++ b/pkgs/development/embedded/lm4tools/default.nix
@@ -105,5 +105,10 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers  = with lib.maintainers; [ rrbutani ];
     mainProgram  = "lm4flash";
     platforms    = with lib.platforms; unix ++ windows;
+    badPlatforms = with lib.systems.inspect; [
+      # `libusb1` doesn't appear to produce DLLs; we get runtime errors when
+      # not linking statically.
+      { isStatic = false; parsed = patterns.isWindows; }
+    ];
   };
 })
