From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: linux-notification-center
Date: Fri, 31 Jul 2020 01:54:14 +0000
Message-ID: <94273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94273
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

linux-notification-center is a WM-agnostic notification-daemon and notification center using GTK3.

**Metadata**

* homepage URL: https://github.com/phuhl/linux_notification_center
* source URL: https://github.com/phuhl/linux_notification_center
* license: bsd3
* platforms: linux

I tried packaging the Haskell program but ran in the following issues:
- `hgettext` is broken:
  Building with `allowBroken = true` and [this patch](https://github.com/haskell-hvr/hgettext/commit/e930c5d0b1d9291f55a4f86d9bcdf51fcdb2cde3.patch) worked?
- `system-locale` is broken:
  It depends on `time >= 1.5 && < 1.9` which is not packaged in haskellPackages (I think it would require an entry in `extra-packages` in `hackage2nix.yml`)

I have never packaged a Haskell program before and only got so far as the following patch (on the haskell-update branch)
``` patch
diff --git a/pkgs/applications/misc/linux-notification-center/default.nix b/pkgs/applications/misc/linux-notification-center/default.nix
new file mode 100644
index 00000000000..15ac6876fb1
--- /dev/null
+++ b/pkgs/applications/misc/linux-notification-center/default.nix
@@ -0,0 +1,69 @@
+{ lib
+, mkDerivation
+, fetchFromGitHub
+, haskellPackages
+, haskell
+, systemd
+, Cabal
+, libdbusmenu
+, fetchpatch
+}:
+
+mkDerivation rec {
+  pname = "linux-notification-center";
+  version = "1.7.2";
+
+  src = fetchFromGitHub {
+    owner = "phuhl";
+    repo = "linux_notification_center";
+    rev = version;
+    sha256 = "1j3j9m7hhrq9jk95kpf458dimy08xp7nxd47na6nmcvybdv4kgq8";
+  };
+
+
+  isLibrary = false;
+  isExecutable = true;
+
+  setupHaskellDepends = with haskellPackages; [
+    base
+    Cabal
+  ];
+
+  libraryPkgconfigDepends = [ libdbusmenu ];
+
+  libraryHaskellDepends = with haskellPackages; [
+    base
+    dbus
+    gi-cairo
+    gi-gdk
+    gi-gdkpixbuf
+    gi-gio
+    gi-glib
+    gi-gobject
+    gi-gtk
+    gtk3
+    haskell-gi
+    haskell-gi-base
+    hdaemonize
+    here
+    lens
+    setlocale
+    split
+    tuple
+    time
+    # Broken
+    (hgettext.overrideAttrs (old: {
+      patches = [(fetchpatch {
+        name = "cabal-2.4.patch";
+        url = "https://github.com/haskell-hvr/hgettext/commit/e930c5d0b1d9291f55a4f86d9bcdf51fcdb2cde3.patch";
+        sha256 = "1ipkjwgji3sh1bmq4rh2kjdckbczwiqrwci112rbl1ixwpchx41a";
+      })];
+    }))
+    system-locale
+  ] ++ [ libdbusmenu ];
+
+  description = "A haskell-written notification center for users that like a desktop with style";
+  homepage = "https://github.com/phuhl/linux_notification_center";
+  license = lib.licenses.bsd3;
+  maintainers = with lib.maintainers; [ ];
+}
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
index f1260735479..b83b9021994 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
@@ -94,4 +94,7 @@ self: super: {
   # ghc versions prior to 8.8.x needs additional dependency to compile successfully.
   ghc-lib-parser-ex = addBuildDepend super.ghc-lib-parser-ex self.ghc-lib-parser;
 
+  # system-locale requires time >= 1.5 && < 1.9
+  system-locale = super.system-locale.overrideScope (self: super: { time = self.time_1_8_0_4; });
+
 }
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index ca05752930b..59c1dbcdf2b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2424,6 +2424,7 @@ extra-packages:
   - seqid-streams < 0.2                 # newer versions depend on transformers 0.4.x which we cannot provide in GHC 7.8.x
   - split < 0.2                         # newer versions don't work with GHC 6.12.3
   - tar < 0.4.2.0                       # later versions don't work with GHC < 7.6.x
+  - time == 1.8.*                       # version needed by system-locale
   - these == 0.7.6                      # required by hnix 0.6.1
   - transformers == 0.4.3.*             # the latest version isn't supported by mtl yet
   - vector < 0.10.10                    # newer versions don't work with GHC 6.12.3
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f0ffb10435..595df0f60e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26432,4 +26432,6 @@ in
   jitsi-meet-electron = callPackage ../applications/networking/instant-messengers/jitsi-meet-electron { };
 
   zenstates = callPackage ../os-specific/linux/zenstates {};
+
+  linux-notification-center = haskellPackages.callPackage ../applications/misc/linux-notification-center { };
 }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94273
