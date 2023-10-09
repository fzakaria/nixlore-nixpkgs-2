From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] varnish/modules: update/clean-up
Date: Mon, 09 Oct 2023 01:06:50 +0000
Message-ID: <259886.patch.fd35d495c80c@nixpkgs.nixlore.dev>
In-Reply-To: <259886@nixpkgs.nixlore.dev>
References: <259886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259886/commits/fd35d495c80c5daaf59c0529ace2523e520d4850
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/varnish/modules.nix  | 10 +++-------
 pkgs/servers/varnish/packages.nix |  2 +-
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/varnish/modules.nix b/pkgs/servers/varnish/modules.nix
index 4a921600294c..ee05a8181a5d 100644
--- a/pkgs/servers/varnish/modules.nix
+++ b/pkgs/servers/varnish/modules.nix
@@ -41,12 +41,8 @@ in
     version = "0.15.1";
     sha256 = "1lwgjhgr5yw0d17kbqwlaj5pkn70wvaqqjpa1i0n459nx5cf5pqj";
   };
-  modules20 = common {
-    version = "0.20.0";
-    sha256 = "sha256-3eH3qCa24rWqYXsTTDmm/9LjBMxcxUuozuRzZ3e8cUo=";
-  };
-  modules22 = common {
-    version = "0.22.0";
-    sha256 = "sha256-eoa6i6AuOS4pxQKA/lbJnwFc39cRiLqnBSpPM4Oitrc=";
+  modules23 = common {
+    version = "0.23.0";
+    sha256 = "sha256-Dd1pLMmRC59iRRpReDeQJ8Sv00ojb8InvaMrb+iRv4I=";
   };
 }
diff --git a/pkgs/servers/varnish/packages.nix b/pkgs/servers/varnish/packages.nix
index d382ede8a341..1d0b3e45da7a 100644
--- a/pkgs/servers/varnish/packages.nix
+++ b/pkgs/servers/varnish/packages.nix
@@ -15,6 +15,6 @@
   };
   varnish74Packages = rec {
     varnish = varnish74;
-    modules = (callPackages ./modules.nix { inherit varnish; }).modules22;
+    modules = (callPackages ./modules.nix { inherit varnish; }).modules23;
   };
 }
