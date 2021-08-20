From: "Las Safin" <me@las.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aggregateModules: Use `out` output of modules
Date: Fri, 20 Aug 2021 10:52:05 +0000
Message-ID: <134942.patch.6cde47483126@nixpkgs.nixlore.dev>
In-Reply-To: <134942@nixpkgs.nixlore.dev>
References: <134942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134942/commits/6cde474831266b274908851d700c3e15f726afbe
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kmod/aggregator.nix      | 2 +-
 pkgs/os-specific/linux/v4l2loopback/default.nix | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index cd138f1d7f55..32ec5cb1b692 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -3,7 +3,7 @@
 buildEnv {
   inherit name;
 
-  paths = modules;
+  paths = builtins.map (x: x.out) modules;
 
   postBuild =
     ''
diff --git a/pkgs/os-specific/linux/v4l2loopback/default.nix b/pkgs/os-specific/linux/v4l2loopback/default.nix
index c1aa7be2af6b..9ff6d03fdab4 100644
--- a/pkgs/os-specific/linux/v4l2loopback/default.nix
+++ b/pkgs/os-specific/linux/v4l2loopback/default.nix
@@ -40,6 +40,5 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ fortuneteller2k ];
     platforms = platforms.linux;
-    outputsToInstall = [ "out" ];
   };
 }
