From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netdata: pass it to unfree as it packages an NCUL1-licensed dashboard
Date: Sun, 24 Sep 2023 09:35:05 +0000
Message-ID: <257058.patch.c861e65997c7@nixpkgs.nixlore.dev>
In-Reply-To: <257058@nixpkgs.nixlore.dev>
References: <257058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257058/commits/c861e65997c753eb1f2334412bfa96ea5edff589
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: 256964, since 1.41.0, netdata shipped their cloud dashboard in their open source product
but the cloud dashboard file (minifed) was in fact under another license, called NCUL1 (Netdata Cloud UI License 1.0).

Old versions of the dashboard are still available, but this one is the default one.

In the meantime, I opened issue 16035 in netdata regarding this problem.
---
 lib/licenses.nix                      | 8 ++++++++
 pkgs/tools/system/netdata/default.nix | 3 ++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 0fd641085374..dcc16edd90df 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -840,6 +840,14 @@ in mkLicense lset) ({
     fullName = "University of Illinois/NCSA Open Source License";
   };
 
+  ncul1 = {
+    spdxId = "NCUL1";
+    fullName = "Netdata Cloud UI License v1.0";
+    free = false;
+    redistributable = true; # Only if used in Netdata products.
+    url = "https://raw.githubusercontent.com/netdata/netdata/master/web/gui/v2/LICENSE.md";
+  };
+
   nlpl = {
     spdxId = "NLPL";
     fullName = "No Limit Public License";
diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index e3dbabe1f52e..664e80600153 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -118,7 +118,8 @@ stdenv.mkDerivation rec {
     description = "Real-time performance monitoring tool";
     homepage = "https://www.netdata.cloud/";
     changelog = "https://github.com/netdata/netdata/releases/tag/v${version}";
-    license = licenses.gpl3Plus;
+    # ncul1 for the cloud dashboard
+    license = with licenses; [ gpl3Plus ncul1 ];
     platforms = platforms.unix;
     maintainers = with maintainers; [ raitobezarius ];
   };
