From: "The Starfire" <stfr@pissmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reco: init at 4.0.1
Date: Sat, 14 Oct 2023 07:04:47 +0000
Message-ID: <261004.patch.0e4a3c753ca6@nixpkgs.nixlore.dev>
In-Reply-To: <261004@nixpkgs.nixlore.dev>
References: <261004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261004/commits/0e4a3c753ca660c3963458de2e980c13537625da
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reco/package.nix | 55 ++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/re/reco/package.nix

diff --git a/pkgs/by-name/re/reco/package.nix b/pkgs/by-name/re/reco/package.nix
new file mode 100644
index 000000000000..62861163f2f5
--- /dev/null
+++ b/pkgs/by-name/re/reco/package.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, vala
+, pantheon
+, gst_all_1
+, libgee
+, libpulseaudio
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "reco";
+  version = "4.0.1";
+
+  src = fetchFromGitHub {
+    owner = "ryonakano";
+    repo = "reco";
+    rev = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-tRb43SCDTeEfLIQz3tpzN7Kh4EXmntZ9C+z2yn+4fiY=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    libgee
+    gst_all_1.gstreamer
+    pantheon.granite7
+    libpulseaudio
+  ];
+
+  postInstall = ''
+    mv $out/bin/com.github.ryonakano.reco $out/bin/reco
+    substituteInPlace $out/share/applications/com.github.ryonakano.reco.desktop \
+      --replace 'Exec=com.github.ryonakano.reco' 'Exec=${placeholder "out"}/bin/reco'
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/ryonakano/reco";
+    description = "An audio recorder focused on recording";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ stfr ];
+    platforms = platforms.linux;
+  };
+})
