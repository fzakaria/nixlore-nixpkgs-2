From: "Jonas Madsen" <jmad17@student.aau.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix duplicate Django drv
Date: Tue, 08 Feb 2022 11:01:07 +0000
Message-ID: <158588.patch.44124747fad3@nixpkgs.nixlore.dev>
In-Reply-To: <158588@nixpkgs.nixlore.dev>
References: <158588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158588/commits/44124747fad33e1c58eb77d5952fb4fae28091c7
X-GitHub-Login: Jonasmadsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes duplicate django and actually is the solution to Issue #154950 that was wrongly closed by PR #154153
---
 pkgs/applications/misc/archivebox/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/archivebox/default.nix b/pkgs/applications/misc/archivebox/default.nix
index c5c7187f0139..0998f508b76b 100644
--- a/pkgs/applications/misc/archivebox/default.nix
+++ b/pkgs/applications/misc/archivebox/default.nix
@@ -22,6 +22,9 @@ let
       sha256 = "sha256-Ms55Lum2oMu+w0ASPiKayfdl3/jCpK6SR6FLK6OjZac=";
     };
   });
+  django-extensions' = django-extensions.overrideAttrs (oldAttrs: rec {
+    propagatedBuildInputs = [];
+  });
 in
 
 buildPythonApplication rec {
@@ -37,7 +40,7 @@ buildPythonApplication rec {
     requests
     mypy-extensions
     django_3'
-    django-extensions
+    django-extensions'
     dateparser
     youtube-dl
     python-crontab
