From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-modules/sip: do not generate manylinux wheels on powerpc64le
Date: Sun, 10 Apr 2022 09:33:42 +0000
Message-ID: <168115.patch.33e975b97272@nixpkgs.nixlore.dev>
In-Reply-To: <168115@nixpkgs.nixlore.dev>
References: <168115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168115/commits/33e975b972720e6beee69c0e3ac7640fd74b509b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an alternative fix suggested by @tpwrules for #168083.
Instead of changing the `pythonHostPlatform` used when building
python, we instead refuse to generate `manylinux`-family wheels.

This commit allows PyQt5 to build on powerpc64le.
---
 .../python-modules/sip/fix-manylinux-version.patch        | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sip/fix-manylinux-version.patch b/pkgs/development/python-modules/sip/fix-manylinux-version.patch
index 4b8e99ae8e47..d8e1ea2919ee 100644
--- a/pkgs/development/python-modules/sip/fix-manylinux-version.patch
+++ b/pkgs/development/python-modules/sip/fix-manylinux-version.patch
@@ -1,7 +1,13 @@
 diff --git a/sipbuild/project.py b/sipbuild/project.py
+index 7d9c8c7..e5cf0b8 100644
 --- a/sipbuild/project.py
 +++ b/sipbuild/project.py
-@@ -336,13 +336,13 @@ class Project(AbstractProject, Configurable):
+@@ -332,17 +332,17 @@ class Project(AbstractProject, Configurable):
+ 
+                 platform_tag = '-'.join(parts)
+ 
+-        elif self.py_platform == 'linux' and self.manylinux:
++        elif self.py_platform == 'linux' and self.manylinux and not platform_tag.endswith('-powerpc64le'):
              # We expect a two part tag so leave anything else unchanged.
              parts = platform_tag.split('-')
              if len(parts) == 2:
