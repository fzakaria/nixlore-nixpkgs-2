From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libpeas: Fix update script
Date: Fri, 06 Oct 2023 15:39:22 +0000
Message-ID: <259406.patch.74a418e0fb00@nixpkgs.nixlore.dev>
In-Reply-To: <259406@nixpkgs.nixlore.dev>
References: <259406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259406/commits/74a418e0fb005e656f119708c7d5314651bd3622
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libpeas 2.0 has breaking API changes, let's freeze the update.
---
 pkgs/development/libraries/libpeas/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libpeas/default.nix b/pkgs/development/libraries/libpeas/default.nix
index a345ac704bc8..70d33d86ad19 100644
--- a/pkgs/development/libraries/libpeas/default.nix
+++ b/pkgs/development/libraries/libpeas/default.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation rec {
     updateScript = gnome.updateScript {
       packageName = pname;
       versionPolicy = "odd-unstable";
+      freeze = true;
     };
   };
 
