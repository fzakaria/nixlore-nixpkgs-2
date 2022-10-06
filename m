From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Quote maven directory
Date: Thu, 06 Oct 2022 06:21:59 +0000
Message-ID: <194710.patch.ccd1451d46b9@nixpkgs.nixlore.dev>
In-Reply-To: <194710@nixpkgs.nixlore.dev>
References: <194710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194710/commits/ccd1451d46b94ba863f5635e347116d6df395381
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-maven.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-maven.nix b/pkgs/build-support/build-maven.nix
index f47e3ebc61c2..264530838410 100644
--- a/pkgs/build-support/build-maven.nix
+++ b/pkgs/build-support/build-maven.nix
@@ -29,7 +29,7 @@ infoFile: let
         inherit (metadata) url sha1;
       };
     in ''
-      dir=$out/$(echo ${groupId} | sed 's|\.|/|g')/${artifactId}/${versionDir}
+      dir="$out/$(echo ${groupId} | sed 's|\.|/|g')/${artifactId}/${versionDir}"
       mkdir -p $dir
 
       ${lib.optionalString (fetch != "") ''
