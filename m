From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snac2: 2.15 -> 2.25
Date: Tue, 28 Mar 2023 18:28:56 +0000
Message-ID: <223608.patch.23ae5a06228f@nixpkgs.nixlore.dev>
In-Reply-To: <223608@nixpkgs.nixlore.dev>
References: <223608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223608/commits/23ae5a06228f871d1e4af906415c475abaa2f754
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/grunfink/snac2/src/tag/2.25/RELEASE_NOTES.md
https://codeberg.org/grunfink/snac2/compare/2.15...2.25
---
 pkgs/servers/snac2/default.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/snac2/default.nix b/pkgs/servers/snac2/default.nix
index 0957df8681a6..7f2d6c774d07 100644
--- a/pkgs/servers/snac2/default.nix
+++ b/pkgs/servers/snac2/default.nix
@@ -3,31 +3,42 @@
 , fetchFromGitea
 , curl
 , openssl
+, nix-update-script
+, testers
+, snac2
 }:
 
 stdenv.mkDerivation rec {
   pname = "snac2";
-  version = "2.15";
+  version = "2.25";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "grunfink";
     repo = pname;
     rev = version;
-    hash = "sha256-aK98nolgf/pju6jPZell1qLZMxArDna4FMqf3THGV1I=";
+    hash = "sha256-xWRsJ1b2Ddf4H9KLIyc4GpRc6xUNFRQpIdgfrdPg/0c=";
   };
 
   buildInputs = [ curl openssl ];
 
   makeFlags = [ "PREFIX=$(out)" ];
 
-  preInstall = "mkdir -p $out/bin";
+  passthru = {
+    tests.version = testers.testVersion {
+      package = snac2;
+      command = "${meta.mainProgram} || true";
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = with lib; {
     homepage = "https://codeberg.org/grunfink/snac2";
     description = "A simple, minimalistic ActivityPub instance (2.x, C)";
+    changelog = "https://codeberg.org/grunfink/snac2/src/tag/${version}/RELEASE_NOTES.md";
     license = licenses.mit;
     maintainers = with maintainers; [ misuzu ];
     platforms = platforms.linux;
+    mainProgram = "snac";
   };
 }
