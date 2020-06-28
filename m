From: "John Collins" <collins@braincorporation.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fbprophet almost working
Date: Sun, 28 Jun 2020 02:17:42 +0000
Message-ID: <91701.patch.87d536aa154a@nixpkgs.nixlore.dev>
In-Reply-To: <91701@nixpkgs.nixlore.dev>
References: <91701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91701/commits/87d536aa154a017551234afe72370f3afbde3e47
X-GitHub-Login: cartesian-theatrics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/LunarCalendar/default.nix  | 27 +++++++++++
 .../python-modules/cmdstanpy/default.nix      | 20 ++++++++
 .../python-modules/facebook-sdk/default.nix   |  2 +-
 .../python-modules/fbprophet/default.nix      | 47 +++++++++++++++++++
 .../python-modules/holidays/default.nix       |  4 +-
 .../korean-lunar-calendar/default.nix         | 24 ++++++++++
 .../python-modules/pystan/default.nix         | 29 ++++++++++++
 pkgs/top-level/python-packages.nix            | 10 ++++
 8 files changed, 160 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/LunarCalendar/default.nix
 create mode 100644 pkgs/development/python-modules/cmdstanpy/default.nix
 create mode 100644 pkgs/development/python-modules/fbprophet/default.nix
 create mode 100644 pkgs/development/python-modules/korean-lunar-calendar/default.nix
 create mode 100644 pkgs/development/python-modules/pystan/default.nix

diff --git a/pkgs/development/python-modules/LunarCalendar/default.nix b/pkgs/development/python-modules/LunarCalendar/default.nix
new file mode 100644
index 000000000000..cd0150696a88
--- /dev/null
+++ b/pkgs/development/python-modules/LunarCalendar/default.nix
@@ -0,0 +1,27 @@
+{
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+  python-dateutil,
+  ephem,
+  pytz
+}:
+
+buildPythonPackage rec {
+  pname = "LunarCalendar";
+  version = "0.0.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0npd9fhfr5x2dgixqs62s4x0i9qs7ng6j9abramw6ly35zr444b8";
+  };
+
+  propagatedBuildInputs = [ python-dateutil ephem pytz ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/wolfhong/LunarCalendar";
+    description = "LunarCalendar is a Lunar-Solar Converter, containing a number of lunar and solar festivals in China.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bletham seanjtaylor ];
+  };
+}
diff --git a/pkgs/development/python-modules/cmdstanpy/default.nix b/pkgs/development/python-modules/cmdstanpy/default.nix
new file mode 100644
index 000000000000..0d1927cbe866
--- /dev/null
+++ b/pkgs/development/python-modules/cmdstanpy/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildPythonPackage, fetchPypi, pandas, ujson, numpy }:
+
+buildPythonPackage rec {
+  pname = "cmdstanpy";
+  version = "0.9.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "13x1yr48dzwzvwcp10kxd00gc4kvv37jhdsmv243ql8dq6j40v4i";
+  };
+
+  propagatedBuildInputs = [ pandas ujson numpy ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/stan-dev/cmdstanpy";
+    description = "CmdStanPy is a lightweight interface to Stan for Python users which provides the necessary objects and functions to do Bayesian inference given a probability model written as a Stan program and data.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ CmdStanPy ];
+  };
+}
diff --git a/pkgs/development/python-modules/facebook-sdk/default.nix b/pkgs/development/python-modules/facebook-sdk/default.nix
index e9300edab09d..641929b0d1c1 100644
--- a/pkgs/development/python-modules/facebook-sdk/default.nix
+++ b/pkgs/development/python-modules/facebook-sdk/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "138grz0n6plzdqgi4h6hhszf58bsvx9v76cwj51g1nd3kvkd5g6a";
+    sha256 = "1dx39krafb6cdnd7h5vgwmw4y075s6k3d31a6vhwvqhmdig3294h";
   };
 
   propagatedBuildInputs = [ requests ];
diff --git a/pkgs/development/python-modules/fbprophet/default.nix b/pkgs/development/python-modules/fbprophet/default.nix
new file mode 100644
index 000000000000..8ae1928a14a7
--- /dev/null
+++ b/pkgs/development/python-modules/fbprophet/default.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+  cython,
+  pystan,
+  numpy,
+  pandas,
+  matplotlib,
+  lunar-calendar,
+  cmdstanpy,
+  convertdate,
+  holidays,
+  setuptools-git,
+  python-dateutil,
+  tqdm
+}:
+
+let
+
+  cmdstanpy' = cmdstanpy.overridePythonAttrs (old: rec {
+    pname = "cmdstanpy";
+    version = "0.4.0";
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "07wmv36adp8jxf6zdas8n407dx51q7la486s7s40anvq6q0x412n";
+    };
+  });
+
+in buildPythonPackage rec {
+  pname = "fbprophet";
+  version = "0.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "16w9dag0v0pz5zp590z4dy56d5mybivhcsbhl1lvlk8fa0balzny";
+  };
+
+  propagatedBuildInputs = [ numpy pandas lunar-calendar convertdate holidays pystan cython matplotlib setuptools-git tqdm cmdstanpy' ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/facebook/prophet";
+    description = "Prophet is a procedure for forecasting time series data based on an additive model where non-linear trends are fit with yearly, weekly, and daily seasonality, plus holiday effects.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bletham seanjtaylor ];
+  };
+}
diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index 1620109e82d3..0795605977b3 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, six, dateutil, convertdate }:
+{ stdenv, buildPythonPackage, fetchPypi, six, dateutil, convertdate, korean-lunar-calendar }:
 
 buildPythonPackage rec {
   pname = "holidays";
@@ -9,7 +9,7 @@ buildPythonPackage rec {
     sha256 = "5a91324fcaa4c72a0fe9a13601436f65ee33b2ef033686f4e2228d58a7631970";
   };
 
-  propagatedBuildInputs = [ six dateutil convertdate ];
+  propagatedBuildInputs = [ six dateutil convertdate korean-lunar-calendar ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/dr-prodigy/python-holidays";
diff --git a/pkgs/development/python-modules/korean-lunar-calendar/default.nix b/pkgs/development/python-modules/korean-lunar-calendar/default.nix
new file mode 100644
index 000000000000..05dda65cfbb7
--- /dev/null
+++ b/pkgs/development/python-modules/korean-lunar-calendar/default.nix
@@ -0,0 +1,24 @@
+{
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+}:
+
+buildPythonPackage rec {
+  pname = "korean_lunar_calendar";
+  version = "0.2.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0p97r21298ipgvsqh978aq2n6cvybzp8bskcvj15mm1f76qm9khj";
+  };
+
+  propagatedBuildInputs = [];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/usingsky/korean_lunar_calendar_py";
+    description = "Here is a library to convert Korean lunar-calendar to Gregorian calendar.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ usingsky ];
+  };
+}
diff --git a/pkgs/development/python-modules/pystan/default.nix b/pkgs/development/python-modules/pystan/default.nix
new file mode 100644
index 000000000000..db001f6dfef0
--- /dev/null
+++ b/pkgs/development/python-modules/pystan/default.nix
@@ -0,0 +1,29 @@
+{
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+  cython,
+  numpy
+}:
+
+buildPythonPackage rec {
+  pname = "pystan";
+  version = "2.19.1.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0f5hbv9dhsx3b5yn5kpq5pwi1kxzmg4mdbrndyz2p8hdpj6sv2zs";
+  };
+
+  buildInputs = [ numpy cython ];
+  propagatedBuildInputs = [ ];
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/stan-dev/pystan";
+    description = "PyStan provides a Python interface to Stan, a package for Bayesian inference using the No-U-Turn sampler, a variant of Hamiltonian Monte Carlo.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ahartikainen ariddell ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 068132e388da..8ee03be67887 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2839,6 +2839,16 @@ in {
 
   facebook-sdk = callPackage ../development/python-modules/facebook-sdk { };
 
+  fbprophet = callPackage ../development/python-modules/fbprophet { };
+
+  pystan = callPackage ../development/python-modules/pystan { };
+
+  cmdstanpy = callPackage ../development/python-modules/cmdstanpy { };
+
+  lunar-calendar = callPackage ../development/python-modules/LunarCalendar { };
+
+  korean-lunar-calendar = callPackage ../development/python-modules/korean-lunar-calendar { };
+
   face_recognition = callPackage ../development/python-modules/face_recognition { };
 
   face_recognition_models = callPackage ../development/python-modules/face_recognition_models { };
