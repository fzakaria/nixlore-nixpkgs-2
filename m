From: "IvarWithoutBones" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pineapple: init at 1180
Date: Mon, 05 Oct 2020 20:14:24 +0000
Message-ID: <99656.patch.289c8e503842@nixpkgs.nixlore.dev>
In-Reply-To: <99656@nixpkgs.nixlore.dev>
References: <99656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99656/commits/289c8e5038425ef062cf0091642cbb54c7e538b2
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/pineapple/default.nix | 33 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/misc/emulators/pineapple/default.nix

diff --git a/pkgs/misc/emulators/pineapple/default.nix b/pkgs/misc/emulators/pineapple/default.nix
new file mode 100644
index 000000000000..85e9ff8a32a6
--- /dev/null
+++ b/pkgs/misc/emulators/pineapple/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, appimageTools, fetchurl }:
+let
+  pname = "pineapple";
+  version = "1180";
+  name = "Yuzu-EA-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/pineappleEA/pineappleEA.github.io/releases/download/EA-${version}/${name}.AppImage";
+    sha256 = "0i33mfk854ds566kyy9k9lmjli8f06g1si8rq0qlwipbhmprvm1d";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit name src; };
+in appimageTools.wrapType2 {
+  inherit name src;
+
+  extraInstallCommands = ''
+    mv $out/bin/${name} $out/bin/yuzu
+    install -m 444 -D ${appimageContents}/yuzu.desktop $out/share/applications/yuzu.desktop
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Early Access builds for yuzu";
+    homepage = "https://pineappleEA.github.io";
+    license = with licenses; [
+      gpl2Only
+      # Icons
+      cc-by-nd-30 cc0
+    ];
+    maintainers = [ maintainers.ivar ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fc30afcfbaa..816173450eba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6488,6 +6488,8 @@ in
 
   pim6sd = callPackage ../servers/pim6sd { };
 
+  pineapple = callPackage ../misc/emulators/pineapple { };
+
   pinentry = libsForQt5.callPackage ../tools/security/pinentry {
     libcap = if stdenv.isDarwin then null else libcap;
   };
