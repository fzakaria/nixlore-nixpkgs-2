From: "laura" <laurailway@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] harsh: init at 0.8.28
Date: Sat, 26 Aug 2023 06:09:03 +0000
Message-ID: <251521.patch.9ce33b529ad0@nixpkgs.nixlore.dev>
In-Reply-To: <251521@nixpkgs.nixlore.dev>
References: <251521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251521/commits/9ce33b529ad0ff4d9e3d65bd7b3d87b8da368e46
X-GitHub-Login: LAURAilway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/harsh/default.nix | 30 ++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/applications/misc/harsh/default.nix

diff --git a/pkgs/applications/misc/harsh/default.nix b/pkgs/applications/misc/harsh/default.nix
new file mode 100644
index 0000000000000..374a924c84c79
--- /dev/null
+++ b/pkgs/applications/misc/harsh/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "harsh";
+  version = "0.8.28";
+
+  src = fetchurl {
+    url = "https://github.com/wakatara/harsh/releases/download/v${version}/harsh_Linux_x86_64.tar.gz";
+    sha256 = "0ydz8srxyca1g2wrbvskx69s874rksn2nh4rj54s4xvd5pblyiqq";
+  };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    tar -xf ${src} -C ./
+    mkdir -p $out/bin/
+    cp harsh $out/bin/
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/wakatara/harsh";
+    description = "CLI habit tracking for geeks";
+    license = licenses.mit;
+    maintainers = with maintainers; [ LAURAilway ];
+    platforms = platforms.linux;
+    mainProgram = "harsh";
+  };
+}
