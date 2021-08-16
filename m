From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] emacsPackages.org-mac-link: deprecate phases and use pname&version
Date: Mon, 16 Aug 2021 19:45:41 +0000
Message-ID: <134350.patch.4d6b398950c9@nixpkgs.nixlore.dev>
In-Reply-To: <134350@nixpkgs.nixlore.dev>
References: <134350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134350/commits/4d6b398950c9f5a0839bcde99055d22aadc0149d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/org-mac-link/default.nix    | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/org-mac-link/default.nix b/pkgs/applications/editors/emacs/elisp-packages/org-mac-link/default.nix
index 600e44eb8abe..a1328d8e8f42 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/org-mac-link/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/org-mac-link/default.nix
@@ -1,14 +1,15 @@
 { lib, stdenv, fetchurl, emacs }:
 
 stdenv.mkDerivation {
-  name = "org-mac-link-1.2";
+  pname = "org-mac-link";
+  version = "1.2";
 
   src = fetchurl {
     url = "https://raw.githubusercontent.com/stuartsierra/org-mode/master/contrib/lisp/org-mac-link.el";
     sha256 = "1gkzlfbhg289r1hbqd25szan1wizgk6s99h9xxjip5bjv0jywcx5";
   };
 
-  phases = [ "buildPhase" "installPhase"];
+  dontUnpack = true;
 
   buildInputs = [ emacs ];
 
