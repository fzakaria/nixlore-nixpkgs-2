From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] ensure templates are there
Date: Fri, 09 Jun 2023 16:32:59 +0000
Message-ID: <236877.patch.44b76497a9a3@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877/commits/44b76497a9a35b80a6209ac328dd7e2598da83be
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-backend-package-HTML-templates.patch | 26 +++++++++++++++++++
 pkgs/servers/baserow/default.nix              |  4 +++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/servers/baserow/0001-backend-package-HTML-templates.patch

diff --git a/pkgs/servers/baserow/0001-backend-package-HTML-templates.patch b/pkgs/servers/baserow/0001-backend-package-HTML-templates.patch
new file mode 100644
index 000000000000..ea090e5911f5
--- /dev/null
+++ b/pkgs/servers/baserow/0001-backend-package-HTML-templates.patch
@@ -0,0 +1,26 @@
+From d30489f46fec68ee2ddd369963fe22ed37999d81 Mon Sep 17 00:00:00 2001
+From: Raito Bezarius <masterancpp@gmail.com>
+Date: Mon, 8 May 2023 07:44:16 +0200
+Subject: [PATCH] backend: package HTML templates
+
+---
+ setup.py | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/setup.py b/setup.py
+index 0309d164..bee79602 100644
+--- a/setup.py
++++ b/setup.py
+@@ -30,6 +30,9 @@ setup(
+     "technical expertise. Build a table and define custom fields "
+     "like text, number, file and many more.",
+     platforms=["linux"],
++    package_data={
++        'baserow.core': ['templates/*.html', 'templates/*.eta', 'templates/**/*.eta', 'templates/**/*.html']
++    },
+     package_dir={"": "src"},
+     packages=find_packages("src"),
+     include_package_data=True,
+-- 
+2.40.1
+
diff --git a/pkgs/servers/baserow/default.nix b/pkgs/servers/baserow/default.nix
index 72ad95db33c0..09d267d130a2 100644
--- a/pkgs/servers/baserow/default.nix
+++ b/pkgs/servers/baserow/default.nix
@@ -110,6 +110,10 @@ with python.pkgs; buildPythonApplication rec {
     sed 's/\"hosts\": \[REDIS_URL\]/\"hosts\": \[os.getenv("DJANGO_CHANNEL_REDIS_URL", REDIS_URL)\]/' -i src/baserow/config/settings/base.py
   '';
 
+  patches = [
+    ./0001-backend-package-HTML-templates.patch
+  ];
+
   nativeBuildInputs = [
     makeWrapper
   ];
