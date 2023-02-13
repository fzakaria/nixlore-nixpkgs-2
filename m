From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatcam: mark broken
Date: Mon, 13 Feb 2023 02:48:40 +0000
Message-ID: <216108.patch.e4ce1d523ab3@nixpkgs.nixlore.dev>
In-Reply-To: <216108@nixpkgs.nixlore.dev>
References: <216108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216108/commits/e4ce1d523ab3092e0555f547d812628ca74a32ee
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests have been failing since Shapely was updated to 2.0.0, e.g.:

	Traceback (most recent call last):
	  File "/build/source/tests/test_paint.py", line 89, in test_jump
	    result = Geometry.paint_connect(mkstorage(deepcopy(paths)), self.boundary, tooldia)
	  File "/build/source/camlib.py", line 792, in paint_connect
	    candidate.coords = list(candidate.coords)[::-1]
	AttributeError: can't set attribute 'coords'

The AttributeError comes from non-test code, so I assume the program
is actually broken.

Upstream is dead.  There appears to be a maintained fork[1], but it
fails to build with Python 3.9 so I didn't get very far with it[2].
Not dropping the package though, in case it gets fixed.

[1]: https://bitbucket.org/marius_stanciu/flatcam_beta/
[2]: https://bitbucket.org/jpcgt/flatcam/issues/625/makefile-on-beta-branch-thinks-python-311
---
 pkgs/applications/science/electronics/flatcam/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/electronics/flatcam/default.nix b/pkgs/applications/science/electronics/flatcam/default.nix
index 1f6679625ec7..84da31eb22da 100644
--- a/pkgs/applications/science/electronics/flatcam/default.nix
+++ b/pkgs/applications/science/electronics/flatcam/default.nix
@@ -53,5 +53,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://bitbucket.org/jpcgt/flatcam";
     license = licenses.mit;
     maintainers = with maintainers; [ trepetti ];
+    broken = true;
   };
 }
