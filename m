From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fastnlo_toolkit: refactor to not define rev as environment variable
Date: Thu, 29 Jul 2021 15:52:30 +0000
Message-ID: <131970.patch.a1a34f71dc47@nixpkgs.nixlore.dev>
In-Reply-To: <131970@nixpkgs.nixlore.dev>
References: <131970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131970/commits/a1a34f71dc47eea6fc4b282907c496cd9f505c2f
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/physics/fastnlo_toolkit/default.nix        | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix b/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix
index 06370e1672d1..fae2ff5a0f22 100644
--- a/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix
+++ b/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix
@@ -14,16 +14,19 @@
 , withPython ? false
 }:
 
+let
+  tag = "2823";
+in
+
 stdenv.mkDerivation rec {
   pname = "fastnlo_toolkit";
-  rev = "2823";
-  version = "2.5.0pre-${rev}";
+  version = "2.5.0pre-${tag}";
 
   src = fetchFromGitLab {
     domain = "gitlab.etp.kit.edu";
     owner = "qcd-public";
     repo = "fastNLO";
-    inherit rev;
+    rev = tag;
     hash = "sha256-FEKnEnK90tT4BJJ6MLva9lCl3aYzO1YGdx/8Ol2vM7M=";
   } + /v2.5/toolkit;
 
