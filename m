From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teleirc: init at 2.2.0
Date: Tue, 14 Dec 2021 22:03:00 +0000
Message-ID: <150771.patch.f9a7ad20f5c5@nixpkgs.nixlore.dev>
In-Reply-To: <150771@nixpkgs.nixlore.dev>
References: <150771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150771/commits/f9a7ad20f5c535dfbc3813eb77fc503b0368caee
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/teleirc/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/servers/teleirc/default.nix

diff --git a/pkgs/servers/teleirc/default.nix b/pkgs/servers/teleirc/default.nix
new file mode 100644
index 000000000000..9561236a298b
--- /dev/null
+++ b/pkgs/servers/teleirc/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "teleirc";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "RITlug";
+    repo = "teleirc";
+    rev = "v${version}";
+    sha256 = "sha256-4ySphoMwHMjbctKEpgm6t6lOZSLsvKhAltyxRDDj0ww=";
+  };
+
+  vendorSha256 = "sha256-mum49SL5aMuSOPKBbmjb0JOVj9XN3GsnH0fCu7rnwhk=";
+
+  subPackages = [ "cmd" ];
+
+  meta = with lib; {
+    description = "Telegram - IRC bridge";
+    homepage = "https://docs.teleirc.com";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ fgaz ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a475cee96b9a..7ed845dbc42c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22964,6 +22964,8 @@ with pkgs;
     buildGoModule = buildGo118Module;
   };
 
+  teleirc = callPackage ../servers/teleirc { };
+
   thanos = callPackage ../servers/monitoring/thanos { };
 
   trafficserver = callPackage ../servers/http/trafficserver { };
