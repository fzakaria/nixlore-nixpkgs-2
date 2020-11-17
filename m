From: "Basile Henry" <bjm.henry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] setuptools: Remove date from release tag
Date: Tue, 17 Nov 2020 00:17:52 +0000
Message-ID: <104009.patch.dc53ad9ca68c@nixpkgs.nixlore.dev>
In-Reply-To: <104009@nixpkgs.nixlore.dev>
References: <104009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104009/commits/dc53ad9ca68c8198d2894e6ef96609623a8138d9
X-GitHub-Login: basile-henry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/setuptools/default.nix            |  4 ++++
 .../python-modules/setuptools/tag-date.patch         | 12 ++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/python-modules/setuptools/tag-date.patch

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index b618ec6f634b..51a7330db678 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -27,6 +27,10 @@ let
       name = "${pname}-${version}-source";
     };
 
+    patches = [
+      ./tag-date.patch
+    ];
+
     buildPhase = ''
       ${python.pythonForBuild.interpreter} bootstrap.py
       ${python.pythonForBuild.interpreter} setup.py sdist --formats=gztar
diff --git a/pkgs/development/python-modules/setuptools/tag-date.patch b/pkgs/development/python-modules/setuptools/tag-date.patch
new file mode 100644
index 000000000000..441177a5d17e
--- /dev/null
+++ b/pkgs/development/python-modules/setuptools/tag-date.patch
@@ -0,0 +1,12 @@
+diff --git a/setup.cfg b/setup.cfg
+index f23714b6..8aaeb330 100644
+--- a/setup.cfg
++++ b/setup.cfg
+@@ -1,6 +1,6 @@
+ [egg_info]
+ tag_build = .post
+-tag_date = 1
++tag_date = 0
+
+ [aliases]
+ clean_egg_info = egg_info -Db ''
