From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlander: init at unstable-2021-05-23
Date: Sun, 07 May 2023 17:51:35 +0000
Message-ID: <230554.patch.fc5922aa6630@nixpkgs.nixlore.dev>
In-Reply-To: <230554@nixpkgs.nixlore.dev>
References: <230554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230554/commits/fc5922aa663069870e026f7cb3eeef94e7043f07
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #230028
---
 .../browsers/moonlander/default.nix           | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/moonlander/default.nix

diff --git a/pkgs/applications/networking/browsers/moonlander/default.nix b/pkgs/applications/networking/browsers/moonlander/default.nix
new file mode 100644
index 000000000000..94bbbadecc91
--- /dev/null
+++ b/pkgs/applications/networking/browsers/moonlander/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, stdenv
+, fetchFromSourcehut
+, rustPlatform
+, atk
+, cairo
+, gdk-pixbuf
+, glib
+, gtk3
+, pango
+, pkg-config
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "moonlander";
+  version = "unstable-2021-05-23";
+
+  src = fetchFromSourcehut {
+    owner = "~admicos";
+    repo = "moonlander";
+    rev = "abfb9cd421092b73609a32d0a04d110294a48f5e";
+    hash = "sha256-kpaJRZPPVj8QTFfOx7nq3wN2jmyYASou7cgf+XY2RVU=";
+  };
+
+  cargoHash = "sha256-DL/EtZomrZlOFjUgNm6qnrB1MpXApkYKGubi+dB8aho=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    atk
+    cairo
+    gdk-pixbuf
+    glib
+    gtk3
+    pango
+  ];
+
+  meta = with lib; {
+    description = "Just another \"fancy\" Gemini client";
+    homepage = "https://sr.ht/~admicos/moonlander/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ azahi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17d65f3e7438..80c05e319990 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32277,6 +32277,8 @@ with pkgs;
 
   moolticute = libsForQt5.callPackage ../applications/misc/moolticute { };
 
+  moonlander = callPackage ../applications/networking/browsers/moonlander { };
+
   moonlight-embedded = callPackage ../applications/misc/moonlight-embedded { };
 
   moonlight-qt = libsForQt5.callPackage ../applications/misc/moonlight-qt {
