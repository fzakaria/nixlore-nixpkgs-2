From: "Lukas Wurzinger" <lukas@wrz.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hiraeth: init at 1.0.1
Date: Sat, 03 Jun 2023 15:19:54 +0000
Message-ID: <235790.patch.afefa4fba28a@nixpkgs.nixlore.dev>
In-Reply-To: <235790@nixpkgs.nixlore.dev>
References: <235790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235790/commits/afefa4fba28a860b7ef6bccd80e532bf8a47e041
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/hiraeth/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/servers/hiraeth/default.nix

diff --git a/pkgs/servers/hiraeth/default.nix b/pkgs/servers/hiraeth/default.nix
new file mode 100644
index 000000000000..784762bfeca3
--- /dev/null
+++ b/pkgs/servers/hiraeth/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "hiraeth";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "lukaswrz";
+    repo = "hiraeth";
+    rev = "v${version}";
+    hash = "sha256-IjHQAJH6Kv65iDkVtJaVeAiMXCEyTTpUTTbW7I2Gxrc=";
+  };
+
+  vendorSha256 = "sha256-tyFAd5S1RUn1AA5DbUGsAuvwtLgOgTE6LUzW3clQE9I=";
+
+  meta = {
+    description = "Share files with an expiration date";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.lukaswrz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c841acbd9ae1..286dcb939fb9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25529,6 +25529,8 @@ with pkgs;
 
   hiawatha = callPackage ../servers/http/hiawatha { };
 
+  hiraeth = callPackage ../servers/hiraeth { };
+
   hoard = callPackage ../tools/misc/hoard { inherit (darwin) Security; };
 
   home-assistant = callPackage ../servers/home-assistant { };
