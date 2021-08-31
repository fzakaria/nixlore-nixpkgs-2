From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixUnstable: pre20210802_47e96bb -> pre20210830_50a3586
Date: Tue, 31 Aug 2021 08:25:39 +0000
Message-ID: <136271.patch.8cbe34a84976@nixpkgs.nixlore.dev>
In-Reply-To: <136271@nixpkgs.nixlore.dev>
References: <136271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136271/commits/8cbe34a849760b376521b97d9e3cdd0e168e9543
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 8f89fd6641d1..2348eb48ebfa 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -232,15 +232,21 @@ in rec {
   });
 
   nixUnstable = lib.lowPrio (callPackage common rec {
+    # Update checklist
+    #  - version
+    #  - date
+    #  - src rev/sha256
+    #  - changes in upstream packaging
+    #    git diff OLD..NEW -- $(find . -name \*.nix | grep -v test)
     pname = "nix";
     version = "2.4${suffix}";
-    suffix = "pre20210802_47e96bb";
+    suffix = "pre20210830_${lib.substring 0 7 src.rev}";
 
     src = fetchFromGitHub {
       owner = "NixOS";
       repo = "nix";
-      rev = "47e96bb533f8cacc171bec9b688b134de31a48a9";
-      sha256 = "sha256-vwj1fAGn3Pl9Vr/qSL+oDxuwbRzEdI3dsEg6o3xTmWg=";
+      rev = "50a35860ee9237d341948437c5f70a7f0987d393";
+      sha256 = "sha256-eljjEPJdLK3aDskF7qX4YM/6KCq+w9nr+IKhrKW/AIQ=";
     };
 
     boehmgc = boehmgc_nixUnstable;
