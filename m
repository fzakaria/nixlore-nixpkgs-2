From: "Ivan Babrou" <github@ivan.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libxslt: use python3 on darwin
Date: Fri, 29 Jan 2021 22:08:51 +0000
Message-ID: <111212.patch.b5e6d5606e93@nixpkgs.nixlore.dev>
In-Reply-To: <111212@nixpkgs.nixlore.dev>
References: <111212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111212/commits/b5e6d5606e93ef47bbdde7fe61c99a42fcac2b20
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #63174 where the condition was first introduced.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bec49463f9d0..bc814a00e448 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15555,7 +15555,7 @@ in
   libxmp = callPackage ../development/libraries/libxmp { };
 
   libxslt = callPackage ../development/libraries/libxslt {
-    python = if stdenv.isDarwin then python2 else python3;
+    python = python3;
   };
 
   libxsmm = callPackage ../development/libraries/libxsmm { };
