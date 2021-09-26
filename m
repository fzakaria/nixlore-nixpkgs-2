From: "Charlie Hanley" <charles.scott.hanley+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python3-application: refactor
Date: Sun, 26 Sep 2021 20:14:44 +0000
Message-ID: <139567.patch.cf28ad7e6f7c@nixpkgs.nixlore.dev>
In-Reply-To: <139567@nixpkgs.nixlore.dev>
References: <139567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139567/commits/cf28ad7e6f7cd14e489c5326a54117827f7cf89d
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't interpolate a variable into the URL string because a) if the
variable changes but the hash does not, erroneous cached files may be
used for the FOD; and b) it is convenient for those reading to have the
whole URL so they can open it.
---
 pkgs/development/python-modules/python3-application/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python3-application/default.nix b/pkgs/development/python-modules/python3-application/default.nix
index cddb354a5db2..51794d096d18 100644
--- a/pkgs/development/python-modules/python3-application/default.nix
+++ b/pkgs/development/python-modules/python3-application/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     # Apply bugfix commit that is not yet part of a release
     (fetchpatch {
       name = "fix-time-import.patch";
-      url = "https://github.com/AGProjects/${pname}/commit/695f7d769e69c84e065872ffb403157d0af282fd.patch";
+      url = "https://github.com/AGProjects/python3-application/commit/695f7d769e69c84e065872ffb403157d0af282fd.patch";
       sha256 = "sha256-MGs8uUIFXkPXStOn5oCNNEMVmcKrq8YPl8Xvl3OTOUM=";
     })
   ];
