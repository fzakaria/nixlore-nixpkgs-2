From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd-journal2gelf: unstable-20200813 -> unstable-2022-02-15
Date: Sat, 14 May 2022 01:08:32 +0000
Message-ID: <172956.patch.be97f2d5c652@nixpkgs.nixlore.dev>
In-Reply-To: <172956@nixpkgs.nixlore.dev>
References: <172956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172956/commits/be97f2d5c6526fcf9cbdd98a618ae2543ae06487
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/systemd-journal2gelf/default.nix   | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/system/systemd-journal2gelf/default.nix b/pkgs/tools/system/systemd-journal2gelf/default.nix
index 62a7c9d8aeae..db8d1003cd3c 100644
--- a/pkgs/tools/system/systemd-journal2gelf/default.nix
+++ b/pkgs/tools/system/systemd-journal2gelf/default.nix
@@ -1,21 +1,25 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
-  pname = "SystemdJournal2Gelf-unstable";
-  version = "20200813";
+buildGoModule rec {
+  pname = "SystemdJournal2Gelf";
+  version = "unstable-2022-02-15";
 
   src = fetchFromGitHub {
-    rev = "d389dc8583b752cbd37c389a55a6c82200e47394";
     owner = "parse-nl";
     repo = "SystemdJournal2Gelf";
-    sha256 = "0p38r5kdfcn6n2d44dygrs5xgv51s5qlsfhzzwn16r3n6x91s62b";
-    fetchSubmodules = true;
+    rev = "86f9f41b26b6848345c2424fbf1ff907b876bb5b";
+    sha256 = "sha256-xsrKuZVN6Eb0vG98LbQnFqNxHthv+uL/h2HCDiFY0Oo=";
   };
 
-  goPackagePath = "github.com/parse-nl/SystemdJournal2Gelf";
+  vendorSha256 = null;
+
+  ldflags = [ "-s" "-w" ];
+
+  doCheck = false;
 
   meta = with lib; {
     description = "Export entries from systemd's journal and send them to a graylog server using gelf";
+    homepage = "https://github.com/parse-nl/SystemdJournal2Gelf";
     license = licenses.bsd2;
     maintainers = with maintainers; [ fadenb fpletz ];
     platforms = platforms.unix;
