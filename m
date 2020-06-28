From: "John Collins" <collins@braincorporation.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fix tests, add to maintainers list
Date: Sun, 28 Jun 2020 02:17:43 +0000
Message-ID: <91701.patch.d29d5a5643c7@nixpkgs.nixlore.dev>
In-Reply-To: <91701@nixpkgs.nixlore.dev>
References: <91701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91701/commits/d29d5a5643c76a46f2ed26cc81476e878116c079
X-GitHub-Login: cartesian-theatrics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 35 +++++++++++++++++++
 .../python-modules/LunarCalendar/default.nix  |  2 +-
 .../python-modules/cmdstanpy/default.nix      |  2 +-
 .../python-modules/fbprophet/default.nix      | 11 ++++--
 4 files changed, 46 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1830d7087e64..5d04dc09210b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8989,4 +8989,39 @@
     github = "cpcloud";
     githubId = 417981;
   };
+  bletham = {
+    name = "Ben Letham";
+    email = "6339760+bletham@users.noreply.github.com";
+    github = "bletham";
+    githubId = 6339760;
+  };
+  seanjtaylor = {
+    name = "Sean Taylor";
+    email = "7317+seanjtaylor@users.noreply.github.com";
+    github = "seanjtaylor"
+    githubId = 7317;
+  };
+  usingsky = {
+    name = "Jinil Lee";
+    email = "7775824+usingsky@users.noreply.github.comseanjtaylor";
+    github = "usingsky";
+    githubId = 7775824;
+  };
+  ahartikainen = {
+    name = "Ari Hartikainen";
+    email = "13161958+ahartikainen@users.noreply.github.com";
+    github = "ahartikainen";
+    githubId = 13161958;
+  };
+  ariddell = {
+    name = "Allen Riddell";
+    email = "19950+ariddell@users.noreply.github.com";
+    github = "ariddell";
+    githubId = 19950;
+  };
+  wolfhong = {
+    email = "1505169+wolfhong@users.noreply.github.com";
+    github = "wolfhong";
+    githubId = 1505169;
+  };
 }
diff --git a/pkgs/development/python-modules/LunarCalendar/default.nix b/pkgs/development/python-modules/LunarCalendar/default.nix
index cd0150696a88..0ead9ee3583d 100644
--- a/pkgs/development/python-modules/LunarCalendar/default.nix
+++ b/pkgs/development/python-modules/LunarCalendar/default.nix
@@ -22,6 +22,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/wolfhong/LunarCalendar";
     description = "LunarCalendar is a Lunar-Solar Converter, containing a number of lunar and solar festivals in China.";
     license = licenses.mit;
-    maintainers = with maintainers; [ bletham seanjtaylor ];
+    maintainers = with maintainers; [ wolfhong ];
   };
 }
diff --git a/pkgs/development/python-modules/cmdstanpy/default.nix b/pkgs/development/python-modules/cmdstanpy/default.nix
index 0d1927cbe866..50626402d952 100644
--- a/pkgs/development/python-modules/cmdstanpy/default.nix
+++ b/pkgs/development/python-modules/cmdstanpy/default.nix
@@ -15,6 +15,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/stan-dev/cmdstanpy";
     description = "CmdStanPy is a lightweight interface to Stan for Python users which provides the necessary objects and functions to do Bayesian inference given a probability model written as a Stan program and data.";
     license = licenses.mit;
-    maintainers = with maintainers; [ CmdStanPy ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/fbprophet/default.nix b/pkgs/development/python-modules/fbprophet/default.nix
index 8ae1928a14a7..f72a3eac5cbe 100644
--- a/pkgs/development/python-modules/fbprophet/default.nix
+++ b/pkgs/development/python-modules/fbprophet/default.nix
@@ -13,7 +13,9 @@
   holidays,
   setuptools-git,
   python-dateutil,
-  tqdm
+  setuptools,
+  tqdm,
+  python
 }:
 
 let
@@ -36,7 +38,12 @@ in buildPythonPackage rec {
     sha256 = "16w9dag0v0pz5zp590z4dy56d5mybivhcsbhl1lvlk8fa0balzny";
   };
 
-  propagatedBuildInputs = [ numpy pandas lunar-calendar convertdate holidays pystan cython matplotlib setuptools-git tqdm cmdstanpy' ];
+  propagatedBuildInputs = [ numpy pandas lunar-calendar convertdate holidays pystan cython matplotlib setuptools setuptools-git tqdm cmdstanpy' ];
+
+  checkPhase = ''
+    cd fbprophet/tests/ && ${python.interpreter} -m unittest discover
+  '';
+
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/facebook/prophet";
