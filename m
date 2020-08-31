From: "urlordjames" <urlordjames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.django-user-agents: init at 0.4.0
Date: Mon, 31 Aug 2020 19:35:34 +0000
Message-ID: <96866.patch.ea23eb509bd6@nixpkgs.nixlore.dev>
In-Reply-To: <96866@nixpkgs.nixlore.dev>
References: <96866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96866/commits/ea23eb509bd656b9ab5cb20996efe2fe903f1d57
X-GitHub-Login: urlordjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../django-user-agents/default.nix            | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-user-agents/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 002d8c435e28..c9eed84e244f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8663,6 +8663,12 @@
     githubId = 33242106;
     name = "Uri Baghin";
   };
+  urlordjames = {
+    email = "urlordjames@gmail.com";
+    github = "urlordjames";
+    githubId = 32751441;
+    name = "urlordjames";
+  };
   uskudnik = {
     email = "urban.skudnik@gmail.com";
     github = "uskudnik";
diff --git a/pkgs/development/python-modules/django-user-agents/default.nix b/pkgs/development/python-modules/django-user-agents/default.nix
new file mode 100644
index 000000000000..79311cd23082
--- /dev/null
+++ b/pkgs/development/python-modules/django-user-agents/default.nix
@@ -0,0 +1,28 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, django
+, user-agents
+}:
+
+buildPythonPackage rec {
+  pname = "django-user_agents";
+  version = "0.4.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "051m98z8n6lh159sn9fpj51hnmycdvsl6yd0cxl0xqyf8qhsxa6d";
+  };
+
+  doCheck = false;
+
+  buildInputs = [ django user-agents ];
+
+  meta = with stdenv.lib; {
+    description = "A django package that allows easy identification of visitors' browser, operating system and device information";
+    homepage = "https://github.com/selwin/django-user_agents";
+    license = licenses.mit;
+    maintainers = with maintainers; [ urlordjames ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 72fd49c64f78..746e0bea981e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -563,6 +563,8 @@ in {
 
   django-sesame = callPackage ../development/python-modules/django-sesame { };
 
+  django-user-agents = callPackage ../development/python-modules/django-user-agents { };
+
   bravado-core = callPackage ../development/python-modules/bravado-core { };
 
   breathe = callPackage ../development/python-modules/breathe { };
