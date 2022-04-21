From: "Maas Lalani" <maas@lalani.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hexokinase: init at 2020-08-24
Date: Thu, 21 Apr 2022 23:40:36 +0000
Message-ID: <169650.patch.dcd2a52e801f@nixpkgs.nixlore.dev>
In-Reply-To: <169650@nixpkgs.nixlore.dev>
References: <169650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169650/commits/dcd2a52e801f39d936d77d8d04274837f99df7b5
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hexokinase/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/misc/hexokinase/default.nix

diff --git a/pkgs/applications/misc/hexokinase/default.nix b/pkgs/applications/misc/hexokinase/default.nix
new file mode 100644
index 000000000000..43a492ed9725
--- /dev/null
+++ b/pkgs/applications/misc/hexokinase/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, go
+}:
+
+buildGoModule rec {
+  pname = "hexokinase";
+  version = "2020-08-24";
+
+  src = fetchFromGitHub {
+    owner = "RRethy";
+    repo = "hexokinase";
+    rev = "11fc3efc6752b580083ea7891db8216377571b6d";
+    sha256 = "sha256-m+8G24WEzAXLWEDwxVmGOErECE1KV73tO3dvSByhwYw=";
+  };
+
+  vendorSha256 = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
+
+  meta = with lib; {
+    description = "Fast text scraper to find and convert colours into hex values";
+    homepage = "https://github.com/RRethy/hexokinase";
+    license = licenses.mit;
+    maintainers = with maintainers; [ maaslalani ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61b19ec6ffaf..24364aca81ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26824,6 +26824,8 @@ with pkgs;
 
   haunt = callPackage ../applications/misc/haunt { };
 
+  hexokinase = callPackage ../applications/misc/hexokinase { };
+
   hugo = callPackage ../applications/misc/hugo { buildGoModule = buildGo118Module; };
 
   go-org = callPackage ../applications/misc/go-org { };
