From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] onionshare: disable test_receive_mode_webhook on darwin
Date: Tue, 05 Oct 2021 18:41:40 +0000
Message-ID: <140661.patch.2c53d0ae6a78@nixpkgs.nixlore.dev>
In-Reply-To: <140661@nixpkgs.nixlore.dev>
References: <140661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140661/commits/2c53d0ae6a789e42d797df7c3ccbd30228039820
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in theory we could use libredirect to point it at a fake /etc/passwd
but that seems a little much

(cherry picked from commit 51e1f1525149efbcc0f4f9cf6ffd8004cf8e4523)
---
 pkgs/applications/networking/onionshare/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
index 074fb770b533..19188155862c 100644
--- a/pkgs/applications/networking/onionshare/default.nix
+++ b/pkgs/applications/networking/onionshare/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonApplication
 , substituteAll
 , fetchFromGitHub
@@ -111,6 +112,11 @@ rec {
       "test_firefox_like_behavior"
       "test_if_unmodified_since"
       "test_get_tor_paths_linux"  # expects /usr instead of /nix/store
+    ] ++ lib.optionals stdenv.isDarwin [
+      # on darwin (and only on darwin) onionshare attempts to discover
+      # user's *real* homedir via /etc/passwd, making it more painful
+      # to fake
+      "test_receive_mode_webhook"
     ];
   };
 
