From: "Twinkling Stars" <tvvkstar@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reco: init at 4.0.1
Date: Thu, 05 Oct 2023 08:03:14 +0000
Message-ID: <259136.patch.0932f40ac8a8@nixpkgs.nixlore.dev>
In-Reply-To: <259136@nixpkgs.nixlore.dev>
References: <259136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259136/commits/0932f40ac8a8a1e4d6b4a3447462df196c3bbfe7
X-GitHub-Login: twkstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reco/package.nix | 49 ++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/re/reco/package.nix

diff --git a/pkgs/by-name/re/reco/package.nix b/pkgs/by-name/re/reco/package.nix
new file mode 100644
index 000000000000..2f710b1bc00a
--- /dev/null
+++ b/pkgs/by-name/re/reco/package.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, vala
+, pkg-config
+, wrapGAppsHook
+, libgee
+, pantheon
+, gst_all_1
+, libpulseaudio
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
+    vala
+    pkg-config
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    libgee
+    pantheon.granite7
+    libpulseaudio
+    gst_all_1.gstreamer
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/ryonakano/reco";
+    description = "An audio recorder focused on recording";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ twkstar ];
+    platforms = platforms.linux;
+  };
+})
