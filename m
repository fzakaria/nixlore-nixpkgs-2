From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snac2: 2.12 -> 2.17
Date: Sat, 24 Dec 2022 18:11:27 +0000
Message-ID: <207600.patch.e67c433c7d89@nixpkgs.nixlore.dev>
In-Reply-To: <207600@nixpkgs.nixlore.dev>
References: <207600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207600/commits/e67c433c7d89ea94d4ebd7e7d06c2dfa7669a8ca
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/grunfink/snac2/src/tag/2.16/RELEASE_NOTES.md
https://codeberg.org/grunfink/snac2/compare/2.12...2.17
---
 pkgs/servers/snac2/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/snac2/default.nix b/pkgs/servers/snac2/default.nix
index 2e4a54ff481e..85865dae3f38 100644
--- a/pkgs/servers/snac2/default.nix
+++ b/pkgs/servers/snac2/default.nix
@@ -3,31 +3,38 @@
 , fetchFromGitea
 , curl
 , openssl
+, testers
+, snac2
 }:
 
 stdenv.mkDerivation rec {
   pname = "snac2";
-  version = "2.12";
+  version = "2.17";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "grunfink";
     repo = pname;
     rev = version;
-    hash = "sha256-mSk4qWte3Lksb0fxUfVZGT34eWsS4VfUlGN5yt4/pgs=";
+    hash = "sha256-+UmF7BOLUmd6tZy/CFvQQkRUKCqGcL0xtk2Vj4XCwWw=";
   };
 
   buildInputs = [ curl openssl ];
 
   makeFlags = [ "PREFIX=$(out)" ];
 
-  preInstall = "mkdir -p $out/bin";
+  passthru.tests.version = testers.testVersion {
+    package = snac2;
+    command = "${meta.mainProgram} || true";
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
