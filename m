From: "Lucas Savva" <lucas@m1cr0man.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mailman-web: Rename from mailman-web-unstable
Date: Sun, 11 Apr 2021 12:52:44 +0000
Message-ID: <119135.patch.b2db99771a3b@nixpkgs.nixlore.dev>
In-Reply-To: <119135@nixpkgs.nixlore.dev>
References: <119135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119135/commits/b2db99771a3bab32a12ca56d05881dafdf5b4a42
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also moved setuptools-scm to nativeBuildInputs

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/mail/mailman/web.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/mail/mailman/web.nix b/pkgs/servers/mail/mailman/web.nix
index e53ad6c8d6ec..2f1e9cd251e7 100644
--- a/pkgs/servers/mail/mailman/web.nix
+++ b/pkgs/servers/mail/mailman/web.nix
@@ -3,8 +3,8 @@
 }:
 
 buildPythonPackage rec {
-  pname = "mailman-web-unstable";
-  version = "2021-04-10";
+  pname = "mailman-web";
+  version = "unstable-2021-04-10";
   disabled = !isPy3k;
 
   src = fetchgit {
@@ -25,8 +25,8 @@ buildPythonPackage rec {
     sed -i '/^  Django/d' setup.cfg
   '';
 
-  nativeBuildInputs = [ git makeWrapper ];
-  propagatedBuildInputs = [ hyperkitty postorius whoosh setuptools-scm ];
+  nativeBuildInputs = [ git setuptools-scm makeWrapper ];
+  propagatedBuildInputs = [ hyperkitty postorius whoosh ];
 
   # Tries to check runtime configuration.
   doCheck = false;
