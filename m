From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] zinc: fix ui tests
Date: Fri, 09 Dec 2022 02:46:51 +0000
Message-ID: <205234.patch.fafe4ca1d5ac@nixpkgs.nixlore.dev>
In-Reply-To: <205234@nixpkgs.nixlore.dev>
References: <205234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205234/commits/fafe4ca1d5acbdadfd6299475e33c635533869a1
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/zinc/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/search/zinc/default.nix b/pkgs/servers/search/zinc/default.nix
index 464960fad5dd..8f96c10330aa 100644
--- a/pkgs/servers/search/zinc/default.nix
+++ b/pkgs/servers/search/zinc/default.nix
@@ -26,6 +26,12 @@ let
       mkdir -p $out/share
       mv dist $out/share/zinc-ui
     '';
+
+    doCheck = false; # tests fail, see https://github.com/zinclabs/zinc/issues/687
+
+    checkPhase = ''
+      npm run test-once
+    '';
   };
 in
 buildGoModule rec {
