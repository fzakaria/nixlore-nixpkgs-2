From: "lyonsyonii" <liam@garriga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] miru: init at 3.11.6
Date: Sun, 18 Jun 2023 14:27:14 +0000
Message-ID: <238429.patch.9082d9220469@nixpkgs.nixlore.dev>
In-Reply-To: <238429@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429/commits/9082d92204698a97a0a330d8489aa1a18a0ddb8b
X-GitHub-Login: LyonSyonII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/miru/default.nix | 41 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/video/miru/default.nix

diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
new file mode 100644
index 000000000000..c89e635dae56
--- /dev/null
+++ b/pkgs/applications/video/miru/default.nix
@@ -0,0 +1,41 @@
+{ appimageTools, lib, fetchurl }:
+let
+  pname = "miru";
+  version = "3.11.6";
+  sha256 = "0abc03c5a8cf9557309d054d2281b4267951f5d929c8ee11d4f015ed335ef2f2";
+  description = "Bittorrent streaming software for cats. Stream anime torrents, real-time with no waiting for downloads (If xdg-open isn't working on login, try using ungoogled-chromium)";
+  homepage = "https://github.com/ThaUnknown/miru/";
+  license = lib.licenses.gpl3Only;
+  filename = "linux-Miru-${version}.AppImage";
+in
+appimageTools.wrapType2 rec {
+  name = pname;
+  inherit pname;
+  inherit version;
+
+  src = fetchurl {
+    url = "${homepage}/releases/download/v${version}/${filename}";
+    inherit sha256;
+  };
+
+  extraInstallCommands =
+    let
+      contents = appimageTools.extractType2 { name = filename; inherit src; };
+    in
+    ''
+      mkdir -p "$out/share/applications"
+      mkdir -p "$out/share/lib/miru"
+      cp -r ${contents}/{locales,resources} "$out/share/lib/miru"
+      cp -r ${contents}/usr/* "$out"
+      cp "${contents}/${pname}.desktop" "$out/share/applications/"
+      substituteInPlace $out/share/applications/${pname}.desktop --replace 'Exec=AppRun' 'Exec=${pname}'
+    '';
+
+  meta = with lib; {
+    inherit description;
+    inherit homepage;
+    inherit license;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ lyonsyonii ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index debd2a6ae5e6..f20138c7fd76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10233,6 +10233,8 @@ with pkgs;
 
   mirakurun = callPackage ../applications/video/mirakurun { };
 
+  miru = callPackage ../applications/video/miru { };
+
   miredo = callPackage ../tools/networking/miredo { };
 
   mirrorbits = callPackage ../servers/mirrorbits { };
