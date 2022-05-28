From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] kf5/kapidox: apply suggestions from code review
Date: Sat, 28 May 2022 15:31:37 +0000
Message-ID: <175150.patch.39a77086e1c5@nixpkgs.nixlore.dev>
In-Reply-To: <175150@nixpkgs.nixlore.dev>
References: <175150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175150/commits/39a77086e1c50bc602c803df43b0e72e0f4fe1bb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/kde-frameworks/kapidox.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kapidox.nix b/pkgs/development/libraries/kde-frameworks/kapidox.nix
index a040e1dc77e5..c7dde83bf611 100644
--- a/pkgs/development/libraries/kde-frameworks/kapidox.nix
+++ b/pkgs/development/libraries/kde-frameworks/kapidox.nix
@@ -2,10 +2,11 @@
 
 mkDerivation {
   pname = "kapidox";
+  nativeBuildInputs = [ python3.pkgs.setuptools qtbase ];
+
   buildInputs = with python3.pkgs; [ jinja2 pyyaml requests ];
-  nativeBuildInputs = with python3.pkgs; [ qtbase setuptools ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e 's|"doxy\w\+", ||g' setup.py
   '';
 
