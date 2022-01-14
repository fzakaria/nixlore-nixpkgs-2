From: "Thomas Boerger" <thomas@webhippie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mysides: execute pre and post install hooks
Date: Fri, 14 Jan 2022 22:47:05 +0000
Message-ID: <155053.patch.243eab4832a8@nixpkgs.nixlore.dev>
In-Reply-To: <155053@nixpkgs.nixlore.dev>
References: <155053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155053/commits/243eab4832a8c0333505c575b523720695eb32e1
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/mysides/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/darwin/mysides/default.nix b/pkgs/os-specific/darwin/mysides/default.nix
index 25b789640eba..cdbfee5046a2 100644
--- a/pkgs/os-specific/darwin/mysides/default.nix
+++ b/pkgs/os-specific/darwin/mysides/default.nix
@@ -18,8 +18,12 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     install -Dm755 usr/local/bin/mysides -t $out/bin
+
+    runHook postInstall
   '';
 
   meta = with lib; {
