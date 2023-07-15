From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/46] pkgs.python3.django-bower: init at 5.2.0
Date: Sat, 15 Jul 2023 22:18:50 +0000
Message-ID: <243735.patch.501e885324ae@nixpkgs.nixlore.dev>
In-Reply-To: <243735@nixpkgs.nixlore.dev>
References: <243735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243735/commits/501e885324ae3c06a2ad8a996a4a863e8e83a46e
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-bower/default.nix   | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-bower/default.nix

diff --git a/pkgs/development/python-modules/django-bower/default.nix b/pkgs/development/python-modules/django-bower/default.nix
new file mode 100644
index 000000000000..9e785b0227f3
--- /dev/null
+++ b/pkgs/development/python-modules/django-bower/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, django
+, fetchFromGitHub
+, pythonOlder
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "django-bower";
+  version = "5.2.0";
+
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "nvbn";
+    repo = "django-bower";
+    rev = "refs/tags/${version}";
+    hash = "sha256-TVsFPwdLZ6sMCbxFpMQH4DKQxAUOd8RTCzhrQaPsgf8=";
+  };
+
+  propagatedBuildInputs = [
+    django
+    six
+  ];
+
+  #test depricated
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Easy way to use bower with your Django project";
+    homepage = "https://github.com/nvbn/django-bower/";
+    changelog = "https://github.com/nvbn/django-bower/releases/tag/${version}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ derdennisop ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5337743f2c38..a9d4e59a802d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2574,6 +2574,8 @@ self: super: with self; {
 
   django-autocomplete-light = callPackage ../development/python-modules/django-autocomplete-light { };
 
+  django-bower = callPackage ../development/python-modules/django-bower { };
+
   django-cache-url = callPackage ../development/python-modules/django-cache-url { };
 
   django-cacheops = callPackage ../development/python-modules/django-cacheops { };
