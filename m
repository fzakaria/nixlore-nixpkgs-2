From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.scikit-misc: patchPhase -> postPatch
Date: Sun, 12 Sep 2021 02:28:12 +0000
Message-ID: <137464.patch.60553d262c5a@nixpkgs.nixlore.dev>
In-Reply-To: <137464@nixpkgs.nixlore.dev>
References: <137464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137464/commits/60553d262c5af607523564971e68ce2faf85487d
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/scikit-misc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scikit-misc/default.nix b/pkgs/development/python-modules/scikit-misc/default.nix
index 50dc2e561a0b..2dd592145499 100644
--- a/pkgs/development/python-modules/scikit-misc/default.nix
+++ b/pkgs/development/python-modules/scikit-misc/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     sha256 = "1h8lxyazvq3b2c8blj131zn8wkbzjb8ynpr2a7yaanblfsbzdv92";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace pytest.ini --replace "--cov --cov-report=xml" ""
   '';
 
