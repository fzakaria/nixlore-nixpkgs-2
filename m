From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] geoip-db-tool: init at 0.1.0
Date: Sat, 03 Jun 2023 11:31:33 +0000
Message-ID: <235746.patch.ece4327f689c@nixpkgs.nixlore.dev>
In-Reply-To: <235746@nixpkgs.nixlore.dev>
References: <235746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235746/commits/ece4327f689c0efa00ab3f1db3b5659721bc1713
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/geoip-db-tool/default.nix | 25 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/misc/geoip-db-tool/default.nix

diff --git a/pkgs/tools/misc/geoip-db-tool/default.nix b/pkgs/tools/misc/geoip-db-tool/default.nix
new file mode 100644
index 000000000000..927d45cf1d74
--- /dev/null
+++ b/pkgs/tools/misc/geoip-db-tool/default.nix
@@ -0,0 +1,25 @@
+{ lib, rustPlatform, fetchFromGitHub, tor }:
+
+rustPlatform.buildRustPackage {
+  version = "0.1.0";
+  pname = "geoip-db-tool";
+
+  src = fetchFromGitHub {
+    owner = "torproject";
+    repo = "tor";
+    rev = "tor-${tor.version}";
+    sha256 = "sha256-tOLHwSwo/YK6DeBjQCdOX/C1U9LzVkKSidQ5vgi80fI=";
+  };
+
+  sourceRoot = "source/scripts/maint/geoip/geoip-db-tool";
+
+  cargoHash = "sha256-JstybmGBLsnMCAIUAuW22Dlk5s+53Nv5PZ/6K4yNYrc=";
+
+  meta = with lib; {
+    homepage = "https://github.com/torproject/tor/tree/main/scripts/maint/geoip";
+    description = "A tool used to generate geoip CSV file from IPFire dumped database";
+    license = with licenses; [ mit asl20 ];
+    maintainers = with maintainers; [ linsui ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3b94c19240b..521ae04d25f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20607,6 +20607,8 @@ with pkgs;
 
   geoip = callPackage ../development/libraries/geoip { };
 
+  geoip-db-tool = callPackage ../tools/misc/geoip-db-tool { };
+
   geoipjava = callPackage ../development/libraries/java/geoipjava { };
 
   geomyidae = callPackage ../applications/networking/gopher/geomyidae { };
