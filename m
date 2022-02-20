From: "Charlotte Van Petegem" <charlotte.vanpetegem@ugent.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywlroots: 0.15.8 -> 0.15.9
Date: Sun, 20 Feb 2022 19:37:38 +0000
Message-ID: <161100.patch.23881812cffc@nixpkgs.nixlore.dev>
In-Reply-To: <161100@nixpkgs.nixlore.dev>
References: <161100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161100/commits/23881812cffcd8f0b51d4f3e640438cd40dc017f
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywlroots/default.nix      |  9 ++-----
 .../python-modules/pywlroots/xwayland.patch   | 25 -------------------
 2 files changed, 2 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pywlroots/xwayland.patch

diff --git a/pkgs/development/python-modules/pywlroots/default.nix b/pkgs/development/python-modules/pywlroots/default.nix
index 4babc68be5d0..5cf52185bcaf 100644
--- a/pkgs/development/python-modules/pywlroots/default.nix
+++ b/pkgs/development/python-modules/pywlroots/default.nix
@@ -18,18 +18,13 @@
 
 buildPythonPackage rec {
   pname = "pywlroots";
-  version = "0.15.8";
+  version = "0.15.9";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "5oKeiNRO/5/6gWHPgatn0sHRtPL2B2Fa7S1A7LWr0qM=";
+    sha256 = "V6P5zAvr0L7p+yEjr6To2rKoMPqxIvSPrlLzf6yj3WA=";
   };
 
-  # The XWayland detection uses some hard-coded FHS paths. Since we
-  # know wlroots was built with xwayland support, replace its
-  # detection with `return True`.
-  patches = [ ./xwayland.patch ];
-
   nativeBuildInputs = [ pkg-config ];
   propagatedNativeBuildInputs = [ cffi ];
   buildInputs = [ libinput libxkbcommon pixman xorg.libxcb udev wayland wlroots ];
diff --git a/pkgs/development/python-modules/pywlroots/xwayland.patch b/pkgs/development/python-modules/pywlroots/xwayland.patch
deleted file mode 100644
index f3aaecca2642..000000000000
--- a/pkgs/development/python-modules/pywlroots/xwayland.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/wlroots/ffi_build.py b/wlroots/ffi_build.py
-index bb07ff8..f19efe3 100644
---- a/wlroots/ffi_build.py
-+++ b/wlroots/ffi_build.py
-@@ -55,19 +55,7 @@ def has_xwayland() -> bool:
-     Check for XWayland headers. If present, wlroots was built with XWayland support, so
-     pywlroots can be too.
-     """
--    try:
--        FFI().verify(
--            "#include <wlr/xwayland.h>",
--            define_macros=[("WLR_USE_UNSTABLE", 1)],
--            include_dirs=["/usr/include/pixman-1", include_dir.as_posix()],
--        )
--        return True
--    except VerificationError:
--        print("If XWayland support is not required, ignore the above error message.")
--        print(
--            "If support is required, ensure wlroots was built with -Dxwayland=enabled."
--        )
--        return False
-+    return True
- 
- 
- # backend.h
