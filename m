From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] DO NOT MERGE: solanum: run send1 tests in a loop
Date: Fri, 04 Jun 2021 03:10:05 +0000
Message-ID: <125602.patch.4e1bc9c8ffe3@nixpkgs.nixlore.dev>
In-Reply-To: <125602@nixpkgs.nixlore.dev>
References: <125602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125602/commits/4e1bc9c8ffe3aa2ff5714dd4c681896a83c9dcd3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a flaky test in there and we need more details.
---
 pkgs/servers/irc/solanum/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/irc/solanum/default.nix b/pkgs/servers/irc/solanum/default.nix
index 8080d82a185f..bd8ed4d3ed7f 100644
--- a/pkgs/servers/irc/solanum/default.nix
+++ b/pkgs/servers/irc/solanum/default.nix
@@ -52,6 +52,15 @@ stdenv.mkDerivation rec {
 
   doCheck = !stdenv.isDarwin;
 
+  postCheck = ''
+    cd tests
+    for i in {1..100}
+    do
+      ./runtests -v send1
+    done
+    cd ..
+  '';
+
   enableParallelBuilding = true;
 
   meta = with lib; {
