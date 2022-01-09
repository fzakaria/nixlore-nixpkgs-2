From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tatsu: 5.7.1 -> 5.7.2
Date: Sun, 09 Jan 2022 18:22:01 +0000
Message-ID: <150264.c1008349144@nixpkgs.nixlore.dev>
In-Reply-To: <150264@nixpkgs.nixlore.dev>
References: <150264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150264#issuecomment-1008349144
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update to Python 3.10 took place in the meantime:
<pre>
commit b81f5337c8dc1a764ca9ad43957bccd7e23e0f7f
Author: Jonathan Ringer <jonringer117@gmail.com>
Date:   Wed Dec 8 21:13:38 2021 -0800

    python39Packages.tatsu: disable for python39

diff --git a/pkgs/development/python-modules/tatsu/default.nix b/pkgs/development/python-modules/tatsu/default.nix
index 26f58e41544..789e054dbb0 100644
--- a/pkgs/development/python-modules/tatsu/default.nix
+++ b/pkgs/development/python-modules/tatsu/default.nix
@@ -7,7 +7,7 @@ buildPythonPackage rec {
   pname = "tatsu";
   version = "5.7.1";
   # upstream only supports 3.10+
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.10";

   src = fetchFromGitHub {
     owner = "neogeny";

commit 31964c3bb5f8961f966314167b331eed662bd4ff
Author: Jonathan Ringer <jonringer117@gmail.com>
Date:   Tue Dec 7 23:42:25 2021 -0800

    python3Packages.tatsu: fixup! fix evaluation

diff --git a/pkgs/development/python-modules/tatsu/default.nix b/pkgs/development/python-modules/tatsu/default.nix
index bab7cb4284a..26f58e41544 100644
--- a/pkgs/development/python-modules/tatsu/default.nix
+++ b/pkgs/development/python-modules/tatsu/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
     sha256 = "12ljff6l29q92625pgsg4f7xf4dz6iz1c3zdkzz188s4lnwpy8b8";
   };

-  disabled = pythonOlder "3.8";
-
   nativeBuildInputs = [ pytest-runner ];
   propagatedBuildInputs = [ colorama regex ];
   checkInputs = [ pytestCheckHook pytest-mypy ];

commit 27f124de9d65997552a323ac8b9cc3a9ca7161c0
Author: Jonathan Ringer <jonringer117@gmail.com>
Date:   Tue Dec 7 23:09:59 2021 -0800

    python3Packages.tatsu: disable for python<3.10

diff --git a/pkgs/development/python-modules/tatsu/default.nix b/pkgs/development/python-modules/tatsu/default.nix
index 7a214be34e3..bab7cb4284a 100644
--- a/pkgs/development/python-modules/tatsu/default.nix
+++ b/pkgs/development/python-modules/tatsu/default.nix
@@ -6,6 +6,8 @@
 buildPythonPackage rec {
   pname = "tatsu";
   version = "5.7.1";
+  # upstream only supports 3.10+
+  disabled = pythonOlder "3.9";

   src = fetchFromGitHub {
     owner = "neogeny";

commit 61c881c861d0ee5500f54f96ca7b2b3d767e563d
Author: Jonathan Ringer <jonringer117@gmail.com>
Date:   Tue Dec 7 00:56:26 2021 -0800

    python3Packages.tatsu: 5.6.1 -> 5.7.1

diff --git a/pkgs/development/python-modules/tatsu/default.nix b/pkgs/development/python-modules/tatsu/default.nix
index 83f6d9ac063..7a214be34e3 100644
--- a/pkgs/development/python-modules/tatsu/default.nix
+++ b/pkgs/development/python-modules/tatsu/default.nix
@@ -5,13 +5,13 @@

 buildPythonPackage rec {
   pname = "tatsu";
-  version = "5.6.1";
+  version = "5.7.1";

   src = fetchFromGitHub {
     owner = "neogeny";
     repo = "TatSu";
     rev = "v${version}";
-    sha256 = "149ra1lwax5m1svlv4dwjfqw00lc5vwyfj6zw2v0ammmfm1b94x9";
+    sha256 = "12ljff6l29q92625pgsg4f7xf4dz6iz1c3zdkzz188s4lnwpy8b8";
   };

   disabled = pythonOlder "3.8";
</pre>

So I rebased this on top of that.
