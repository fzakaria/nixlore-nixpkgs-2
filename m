From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] editline: add patch to fix Home and End key in tmux
Date: Tue, 01 Jun 2021 16:35:38 +0000
Message-ID: <125253.patch.d9a0f81c7d7b@nixpkgs.nixlore.dev>
In-Reply-To: <125253@nixpkgs.nixlore.dev>
References: <125253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125253/commits/d9a0f81c7d7bdd306c857d90aacf9723faf8cf7b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix repl` is affected by this usability issue.

(cherry picked from commit f0d26341adad9207d57edbb80736126ba2a295f2)
---
 pkgs/development/libraries/editline/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/editline/default.nix b/pkgs/development/libraries/editline/default.nix
index 1d3ad5c316af..ed327e6fa149 100644
--- a/pkgs/development/libraries/editline/default.nix
+++ b/pkgs/development/libraries/editline/default.nix
@@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    (fetchpatch {
+      name = "fix-for-home-end-in-tmux.patch";
+      url = "https://github.com/troglobit/editline/commit/265c1fb6a0b99bedb157dc7c320f2c9629136518.patch";
+      sha256 = "sha256-9fhQH0hT8BcykGzOUoT18HBtWjjoXnePSGDJQp8GH30=";
+    })
   ];
 
   nativeBuildInputs = [ autoreconfHook ];
