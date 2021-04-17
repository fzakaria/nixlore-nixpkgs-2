From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] plover.dev-with-plugins: init
Date: Sat, 17 Apr 2021 12:17:04 +0000
Message-ID: <119702.patch.afe2082395af@nixpkgs.nixlore.dev>
In-Reply-To: <119702@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702/commits/afe2082395aff44fafa45a03d89a2cf08e8310fd
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/plover/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
index e35c8f570077..0ca1c5a7dbce 100644
--- a/pkgs/applications/misc/plover/default.nix
+++ b/pkgs/applications/misc/plover/default.nix
@@ -75,10 +75,12 @@ rec {
       sha256 = "sha256-7OyGmSwOvoqwbBgXdfUUmwvjszUNRPlD4XyBeJ29vBg=";
     };
 
-    propagatedBuildInputs = [
+    buildInputs = [
       # plover.dev
       dev
+    ];
 
+    propagatedBuildInputs = [
       pip pkginfo pygments
       readme_renderer requests
       requests-cache requests-futures
@@ -95,4 +97,12 @@ rec {
       maintainers = with maintainers; [ evils ];
     };
   };
+
+  dev-with-plugins = dev.overrideAttrs (old: {
+    pname = "plover-with-plugins";
+    propagatedBuildInputs = old.propagatedBuildInputs ++ [ plugins-manager ];
+
+    # the plugin manager installs plugins as local python packages
+    permitUserSite = true;
+  });
 }
