From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maven: use latest jdk
Date: Mon, 01 Feb 2021 09:33:00 +0000
Message-ID: <111537.patch.8e2591638e42@nixpkgs.nixlore.dev>
In-Reply-To: <111537@nixpkgs.nixlore.dev>
References: <111537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111537/commits/8e2591638e427b5bc9cd042f4665d3f671163476
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jdk8 is inconveniently old. Picking between `jdk` and `jdk11` is not
straightforward, but since https://maven.apache.org/download.cgi
does not list an upper bound on the JDK version I think it makes sense
to go with the latest release rather than with the latest LTS release.
Projects that want to target a specific JDK should set up their build
to achieve that anyway (or can fall back to a previous JDK if that is
hard).
---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 73b42d95b288..d252d5ebfb74 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12339,9 +12339,7 @@ in
   massif-visualizer = libsForQt5.callPackage ../development/tools/analysis/massif-visualizer { };
 
   maven = maven3;
-  maven3 = callPackage ../development/tools/build-managers/apache-maven {
-    jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
-  };
+  maven3 = callPackage ../development/tools/build-managers/apache-maven { };
 
   mavproxy = python3Packages.callPackage ../applications/science/robotics/mavproxy { };
 
