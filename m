From: "Knarkzel" <85593302+knarkzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Add dorion package that builds, crashes during runtime
Date: Thu, 31 Aug 2023 19:31:57 +0000
Message-ID: <252627.patch.1ff9e329f2f3@nixpkgs.nixlore.dev>
In-Reply-To: <252627@nixpkgs.nixlore.dev>
References: <252627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252627/commits/1ff9e329f2f34f1402b142dbcdcb78629d1e7b97
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/dorion/default.nix     | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/dorion/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/dorion/default.nix b/pkgs/applications/networking/instant-messengers/dorion/default.nix
new file mode 100644
index 0000000000000..b33039dad5128
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/dorion/default.nix
@@ -0,0 +1,46 @@
+{ stdenv
+, lib
+, dpkg
+, fetchurl
+, autoPatchelfHook
+, webkitgtk
+, libappindicator
+, libayatana-appindicator
+}:
+
+stdenv.mkDerivation rec {
+  name = "dorion";
+  version = "1.0.1";
+
+  src = fetchurl {
+    url = "https://github.com/SpikeHD/Dorion/releases/download/v${version}/dorion_${version}_amd64.deb";
+    sha256 = "sha256-RKqu+aNLCbjH+802PCboiayYqGlTTOJDjzHaAMyIbj8=";
+  };
+
+  runtimeDependencies = [ libappindicator libayatana-appindicator ];
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    webkitgtk
+  ];
+
+  unpackCmd = "dpkg-deb -x $curSrc source";
+
+  installPhase = ''
+    mv usr $out
+  '';
+
+  meta = with lib; {
+    description = "Tiny alternative Discord client with a smaller footprint, themes and plugins, multi-profile, and more!";
+    homepage = "https://github.com/SpikeHD/Dorion";
+    maintainers = [ maintainers.nyanbinary ];
+    license = licenses.gpl3Only;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = platforms.linux;
+    mainProgram = "dorion";
+  };
+}
