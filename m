From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.requests: set system wide certificate location
Date: Mon, 27 Jul 2020 19:28:37 +0000
Message-ID: <94024.patch.eaca424d4d25@nixpkgs.nixlore.dev>
In-Reply-To: <94024@nixpkgs.nixlore.dev>
References: <94024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94024/commits/eaca424d4d259e00cf8993b7ccd05d87e8b25fb7
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/requests/default.nix           |  4 ++++
 .../requests/default_ca_bundle.patch              | 15 +++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/python-modules/requests/default_ca_bundle.patch

diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
index 9b443df4be4c..9b7e1e01aa84 100644
--- a/pkgs/development/python-modules/requests/default.nix
+++ b/pkgs/development/python-modules/requests/default.nix
@@ -11,6 +11,10 @@ buildPythonPackage rec {
     sha256 = "1rhpg0jb08v0gd7f19jjiwlcdnxpmqi1fhvw7r4s9avddi4kvx5k";
   };
 
+  patches = [
+    ./default_ca_bundle.patch
+  ];
+
   nativeBuildInputs = [ pytest ];
   propagatedBuildInputs = [ urllib3 idna chardet certifi ];
   # sadly, tests require networking
diff --git a/pkgs/development/python-modules/requests/default_ca_bundle.patch b/pkgs/development/python-modules/requests/default_ca_bundle.patch
new file mode 100644
index 000000000000..e98bd81bd275
--- /dev/null
+++ b/pkgs/development/python-modules/requests/default_ca_bundle.patch
@@ -0,0 +1,15 @@
+diff --git a/requests/sessions.py b/requests/sessions.py
+index e8e2d609..3d728851 100644
+--- a/requests/sessions.py
++++ b/requests/sessions.py
+@@ -704,7 +704,9 @@ class Session(SessionRedirectMixin):
+             # with cURL.
+             if verify is True or verify is None:
+                 verify = (os.environ.get('REQUESTS_CA_BUNDLE') or
+-                          os.environ.get('CURL_CA_BUNDLE'))
++                          os.environ.get('CURL_CA_BUNDLE') or
++                          "/etc/ssl/certs/ca-bundle.crt"
++                          )
+ 
+         # Merge all the kwargs.
+         proxies = merge_setting(proxies, self.proxies)
