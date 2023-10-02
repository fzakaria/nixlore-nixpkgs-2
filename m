From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feedbackd: add passthru.updateScript
Date: Mon, 02 Oct 2023 13:56:15 +0000
Message-ID: <258584.patch.14d5ff3aaeb4@nixpkgs.nixlore.dev>
In-Reply-To: <258584@nixpkgs.nixlore.dev>
References: <258584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258584/commits/14d5ff3aaeb4eea726a3603f6ef563db89720e8d
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://source.puri.sm/Librem5/feedbackd/-/tags
---
 pkgs/applications/misc/feedbackd/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
index 45da9c1afaa8..78de787a2807 100644
--- a/pkgs/applications/misc/feedbackd/default.nix
+++ b/pkgs/applications/misc/feedbackd/default.nix
@@ -18,6 +18,7 @@
 , json-glib
 , libgudev
 , dbus
+, gitUpdater
 }:
 
 let
@@ -97,6 +98,10 @@ stdenv.mkDerivation rec {
     fi
   '';
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
   meta = with lib; {
     description = "A daemon to provide haptic (and later more) feedback on events";
     homepage = "https://source.puri.sm/Librem5/feedbackd";
