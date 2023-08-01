From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3.pkgs.imageio-ffmpeg: fix build dependency constraints
Date: Tue, 01 Aug 2023 09:34:08 +0000
Message-ID: <246529.patch.621daaea6948@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/621daaea694851980b6027e7d17e6edb16274137
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imageio-ffmpeg/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/imageio-ffmpeg/default.nix b/pkgs/development/python-modules/imageio-ffmpeg/default.nix
index 141654fd9595..a59d55a4aed6 100644
--- a/pkgs/development/python-modules/imageio-ffmpeg/default.nix
+++ b/pkgs/development/python-modules/imageio-ffmpeg/default.nix
@@ -25,6 +25,12 @@ buildPythonPackage rec {
     })
   ];
 
+  # https://github.com/imageio/imageio-ffmpeg/issues/59
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace 'setup_requires=["pip>19"]' 'setup_requires=[]'
+  '';
+
   checkPhase = ''
     runHook preCheck
 
@@ -44,5 +50,4 @@ buildPythonPackage rec {
     license = licenses.bsd2;
     maintainers = [ maintainers.pmiddend ];
   };
-
 }
