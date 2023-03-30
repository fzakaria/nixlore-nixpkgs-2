From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchpatch: always output in unified format
Date: Thu, 30 Mar 2023 21:23:26 +0000
Message-ID: <223966.patch.f6445e834882@nixpkgs.nixlore.dev>
In-Reply-To: <223966@nixpkgs.nixlore.dev>
References: <223966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223966/commits/f6445e8348823874c387933f4e660f013211db8b
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchpatch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
index a3ca6685147d..38ef14cf3b81 100644
--- a/pkgs/build-support/fetchpatch/default.nix
+++ b/pkgs/build-support/fetchpatch/default.nix
@@ -71,7 +71,7 @@ fetchurl ({
     fi
 
     ${patchutils}/bin/filterdiff \
-      -p1 \
+      -p1 --format=unified \
       ${builtins.toString (builtins.map (x: "-x ${lib.escapeShellArg x}") excludes)} \
       ${builtins.toString (builtins.map (x: "-i ${lib.escapeShellArg x}") includes)} \
       "$tmpfile" > "$out"
