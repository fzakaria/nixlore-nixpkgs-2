From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomad: Update to nomad 1.0.16 and go1.16
Date: Sat, 29 Jan 2022 04:16:37 +0000
Message-ID: <157232.patch.e724e6dbd7e1@nixpkgs.nixlore.dev>
In-Reply-To: <157232@nixpkgs.nixlore.dev>
References: <157232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157232/commits/e724e6dbd7e1a52e791a15ad0d7c177dfe1bb613
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/hashicorp/nomad/blob/v1.0.16/CHANGELOG.md nomad
1.0.15 and 1.0.16 support go1.16 (since go 1.15 is out of support and
  has CVEs).
---
 pkgs/applications/networking/cluster/nomad/1.0.nix | 4 ++--
 pkgs/top-level/all-packages.nix                    | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nomad/1.0.nix b/pkgs/applications/networking/cluster/nomad/1.0.nix
index 079c957ebb0f..6e89a3894729 100644
--- a/pkgs/applications/networking/cluster/nomad/1.0.nix
+++ b/pkgs/applications/networking/cluster/nomad/1.0.nix
@@ -6,6 +6,6 @@
 
 callPackage ./generic.nix {
   inherit buildGoPackage nvidia_x11 nvidiaGpuSupport;
-  version = "1.0.13";
-  sha256 = "19wlma2y8lpb7p01wb0l20rb6nvrvldz0mm3qfisx33y56ykjyh8";
+  version = "1.0.16";
+  sha256 = "sha256-anaHRgKLoUxcHUPRIX8aN7uzNPXVvKnalPTmZJchDUo=";
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ad79491f458..eab9749ce9ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8088,7 +8088,7 @@ with pkgs;
   # Upstream partially documents used Go versions here
   # https://github.com/hashicorp/nomad/blob/master/contributing/golang.md
   nomad_1_0 = callPackage ../applications/networking/cluster/nomad/1.0.nix {
-    buildGoPackage = buildGo115Package;
+    buildGoPackage = buildGo116Package;
     inherit (linuxPackages) nvidia_x11;
     nvidiaGpuSupport = config.cudaSupport or false;
   };
