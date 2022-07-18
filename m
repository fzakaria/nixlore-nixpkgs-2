From: "Nikola Knezevic" <nikola.knezevic@imc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hub: switch to go 1.17
Date: Mon, 18 Jul 2022 11:38:24 +0000
Message-ID: <181942.patch.2dd368e76eb8@nixpkgs.nixlore.dev>
In-Reply-To: <181942@nixpkgs.nixlore.dev>
References: <181942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181942/commits/2dd368e76eb88336cca7729a4aebfea36a160184
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently nixpkgs switched to using go 1.18 as the default for building
go packages. However, hub is still not ready for 1.18 and fails
building. This change pins go to 1.17 for hub.
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58a47d5ed77c..26151eefa3a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7262,7 +7262,9 @@ with pkgs;
 
   hurl = callPackage ../tools/networking/hurl { };
 
-  hub = callPackage ../applications/version-management/git-and-tools/hub { };
+  hub = callPackage ../applications/version-management/git-and-tools/hub {
+    buildGoPackage = buildGo117Package;
+  };
 
   hubicfuse = callPackage ../tools/filesystems/hubicfuse { };
 
