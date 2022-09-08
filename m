From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.bitcoinlib: update meta
Date: Thu, 08 Sep 2022 21:37:45 +0000
Message-ID: <190394.patch.5bd049fe7b57@nixpkgs.nixlore.dev>
In-Reply-To: <190394@nixpkgs.nixlore.dev>
References: <190394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190394/commits/5bd049fe7b575726465d2462b50c84f6261243ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bitcoinlib/default.nix           | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/bitcoinlib/default.nix b/pkgs/development/python-modules/bitcoinlib/default.nix
index de64b53d0775..03d7db7ead02 100644
--- a/pkgs/development/python-modules/bitcoinlib/default.nix
+++ b/pkgs/development/python-modules/bitcoinlib/default.nix
@@ -7,8 +7,8 @@ buildPythonPackage rec {
   disabled = !isPy3k;
 
   src = fetchFromGitHub {
-    owner  = "petertodd";
-    repo   = "python-bitcoinlib";
+    owner = "petertodd";
+    repo = "python-bitcoinlib";
     rev = "refs/tags/python-bitcoinlib-v${version}";
     sha256 = "sha256-/VgCTN010W/Svdrs0mGA8W1YZnyTHhcaWJKgP/c8CN8=";
   };
@@ -19,10 +19,11 @@ buildPythonPackage rec {
       "'${lib.getLib openssl}/lib/libssl${stdenv.hostPlatform.extensions.sharedLibrary}'"
   '';
 
-  meta = {
-    homepage = src.meta.homepage;
+  meta = with lib; {
+    homepage = "https://github.com/petertodd/python-bitcoinlib";
     description = "Easy interface to the Bitcoin data structures and protocol";
-    license = with lib.licenses; [ lgpl3 ];
-    maintainers = with lib.maintainers; [ jb55 ];
+    changelog = "https://github.com/petertodd/python-bitcoinlib/raw/${src.rev}/release-notes.md";
+    license = with licenses; [ lgpl3Plus ];
+    maintainers = with maintainers; [ jb55 ];
   };
 }
