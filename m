From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] Call to pre and post check hooks
Date: Sun, 31 Oct 2021 16:49:01 +0000
Message-ID: <144010.patch.83ea1277bcb6@nixpkgs.nixlore.dev>
In-Reply-To: <144010@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010/commits/83ea1277bcb642dfafd1697f6524ee65248f5ea7
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Burns <52847440+r-burns@users.noreply.github.com>
---
 pkgs/servers/nfd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
index 96d7e35af01f..e3f7c84b82db 100644
--- a/pkgs/servers/nfd/default.nix
+++ b/pkgs/servers/nfd/default.nix
@@ -37,10 +37,12 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
   checkPhase = ''
+    runHook preCheck
     build/unit-tests-core
     # build/unit-tests-daemon # 3 tests fail
     build/unit-tests-rib
     build/unit-tests-tools
+    runHook postCheck
   '';
 
   meta = with lib; {
