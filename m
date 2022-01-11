From: "Sam Hug" <s@m-h.ug>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jenkins-job-builder: fix build, relax pyyaml version constraint
Date: Tue, 11 Jan 2022 17:55:42 +0000
Message-ID: <154621.patch.20d9f5d9f3f3@nixpkgs.nixlore.dev>
In-Reply-To: <154621@nixpkgs.nixlore.dev>
References: <154621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154621/commits/20d9f5d9f3f3098b73eed20a867f3ab615dc87ae
X-GitHub-Login: samhug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/jenkins-job-builder/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/jenkins-job-builder/default.nix b/pkgs/development/python-modules/jenkins-job-builder/default.nix
index 5613b904f63d..89b9ba1f6df0 100644
--- a/pkgs/development/python-modules/jenkins-job-builder/default.nix
+++ b/pkgs/development/python-modules/jenkins-job-builder/default.nix
@@ -17,6 +17,9 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
+    # relax version constraint, https://storyboard.openstack.org/#!/story/2009723
+    substituteInPlace requirements.txt --replace 'PyYAML>=3.10.0,<6' 'PyYAML>=3.10.0'
+
     export HOME=$TMPDIR
   '';
 
