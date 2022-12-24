From: "helmi.nour" <helmiinour@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] xteve init 2.2.0
Date: Sat, 24 Dec 2022 03:21:36 +0000
Message-ID: <207509.patch.ba5a6768db7b@nixpkgs.nixlore.dev>
In-Reply-To: <207509@nixpkgs.nixlore.dev>
References: <207509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207509/commits/ba5a6768db7b0355bd52ccd49f9b8291d9b0ff8e
X-GitHub-Login: NRHelmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/xteve/default.nix  | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/servers/xteve/default.nix

diff --git a/pkgs/servers/xteve/default.nix b/pkgs/servers/xteve/default.nix
new file mode 100644
index 000000000000..d3ede4e3ec46
--- /dev/null
+++ b/pkgs/servers/xteve/default.nix
@@ -0,0 +1,28 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+let
+  owner = "xteve-project";
+  repo  = "xTeVe";
+  version = "2.2.0.200";
+
+in buildGoModule rec {
+  pname = "xteve";
+  inherit version;
+
+  src = fetchFromGitHub {
+    inherit owner repo;
+    rev = version;
+    sha256 = "sha256-hD4GudSkGZO41nR/CgcMg/SqKjpAO1yJDkfwa8AUges=";
+  };
+
+  vendorSha256 = "sha256-oPkSWpqNozfSFLIFsJ+e2pOL6CcR91YHbqibEVF2aSk=";
+
+  meta = with lib; {
+    description = ''
+      M3U Proxy for Plex DVR and Emby Live TV.
+    '';
+    homepage = "https://github.com/xteve-project/xTeVe";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d15e16d3737..bfeab67edf55 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12896,6 +12896,8 @@ with pkgs;
 
   xray = callPackage ../tools/networking/xray { };
 
+  xteve = callPackage ../servers/xteve { };
+
   testdisk = libsForQt5.callPackage ../tools/system/testdisk { };
 
   testdisk-qt = testdisk.override { enableQt = true; };
