From: "justinlime" <justinlime1999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Added Maxfetch
Date: Mon, 26 Jun 2023 20:00:12 +0000
Message-ID: <239992.patch.61235f5a1623@nixpkgs.nixlore.dev>
In-Reply-To: <239992@nixpkgs.nixlore.dev>
References: <239992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239992/commits/61235f5a162382e1bef16187cc72abd88182a114
X-GitHub-Login: justinlime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/maxfetch/default.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/misc/maxfetch/default.nix

diff --git a/pkgs/misc/maxfetch/default.nix b/pkgs/misc/maxfetch/default.nix
new file mode 100644
index 000000000000..1c69d4e98aed
--- /dev/null
+++ b/pkgs/misc/maxfetch/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub,bash }:
+stdenv.mkDerivation rec {
+  name = "maxfetch-${version}";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "jobcmax";
+    repo = "maxfetch";
+    rev = "6ef37bc7780221894d6daff118a4866cc846aed8";
+    sha256 = "sha256-9rw51wo01N/pKFOZjuX/onHJ0nODwSx5SCabpXE/JFc=";
+  };
+
+  nativeBuildInputs = [ ];
+  buildInputs = [ bash ];
+
+  buildPhase = ''
+    chmod +x maxfetch
+    sed -i '/uptime/d' maxfetch
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp maxfetch $out/bin
+  '';
+}
