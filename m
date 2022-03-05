From: "Pontus Stenetorp" <pontus@stenetorp.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surf: set PREFIX for both build and install
Date: Sat, 05 Mar 2022 16:15:48 +0000
Message-ID: <162911.patch.6d45fa725acb@nixpkgs.nixlore.dev>
In-Reply-To: <162911@nixpkgs.nixlore.dev>
References: <162911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162911/commits/6d45fa725acb42c10a2c204fb610129714449322
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #162727 as the WebKitWebExtension will now load properly.
---
 pkgs/applications/networking/browsers/surf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/surf/default.nix b/pkgs/applications/networking/browsers/surf/default.nix
index 7bf3ee9e75b0..c79aa1d6f1d6 100644
--- a/pkgs/applications/networking/browsers/surf/default.nix
+++ b/pkgs/applications/networking/browsers/surf/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   inherit patches;
 
-  installFlags = [ "PREFIX=$(out)" ];
+  makeFlags = [ "PREFIX=$(out)" ];
 
   # Add run-time dependencies to PATH. Append them to PATH so the user can
   # override the dependencies with their own PATH.
