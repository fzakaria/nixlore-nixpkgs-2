From: "Johannes Arnold" <johannes.arnold@stud.uni-hannover.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] python3Packages.file_read_backwards: init at 2.0.0
Date: Wed, 19 Jan 2022 21:37:00 +0000
Message-ID: <155728.patch.b6b3d1d2cf52@nixpkgs.nixlore.dev>
In-Reply-To: <155728@nixpkgs.nixlore.dev>
References: <155728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155728/commits/b6b3d1d2cf5211a59bb61b64cae557fa64df9d1e
X-GitHub-Login: florpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/plugins.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
index db84d691d510..ae82d4023247 100644
--- a/pkgs/applications/misc/octoprint/plugins.nix
+++ b/pkgs/applications/misc/octoprint/plugins.nix
@@ -431,7 +431,10 @@ in
       sha256 = "13q20g7brabplc198jh67lk65rn140r8217iak9b2jy3in8fggv4";
     };
 
-    propagatedBuildInputs = with super; [ awesome-slugify setuptools pillow sarge six psutil file_read_backwards ];
+    # Test fails due to code executed on import, see #136513
+    #pythonImportsCheck = [ "octoprint_octolapse" ];
+
+    propagatedBuildInputs = with super; [ awesome-slugify setuptools pillow sarge six psutil file-read-backwards ];
 
     meta = with lib; {
       description = "Stabilized timelapses for Octoprint";
