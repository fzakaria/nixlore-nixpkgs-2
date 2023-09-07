From: "Ahmad Fatoum" <ahmad@a3f.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microcom: 2019.01.0 -> 2023.09.0
Date: Thu, 07 Sep 2023 10:32:18 +0000
Message-ID: <253831.patch.46fc99a2b139@nixpkgs.nixlore.dev>
In-Reply-To: <253831@nixpkgs.nixlore.dev>
References: <253831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253831/commits/46fc99a2b1391e5b6a881644891a113bb295e395
X-GitHub-Login: a3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most importantly, this release switches to using flock on the TTY device
instead of lock files, which necessitated the constant use of --force.

Diff: https://github.com/pengutronix/microcom/compare/v2019.01.0...v2023.09.0

Changelog: https://github.com/pengutronix/microcom/releases/tag/v2023.09.0
---
 pkgs/applications/terminal-emulators/microcom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/microcom/default.nix b/pkgs/applications/terminal-emulators/microcom/default.nix
index 8377505ec1c5..890a70ac30b7 100644
--- a/pkgs/applications/terminal-emulators/microcom/default.nix
+++ b/pkgs/applications/terminal-emulators/microcom/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "microcom";
-  version = "2019.01.0";
+  version = "2023.09.0";
 
   src = fetchFromGitHub {
     owner = "pengutronix";
     repo = pname;
     rev = "v${version}";
-    sha256 = "056v28hvagnzns6p8i3bq8609k82d3w1ab2lab5dr4cdfwhs4pqj";
+    hash = "sha256-CT/myxOK4U3DzliGsa45WMIFcYLjcoxx6w5S1NL5c7Y=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
