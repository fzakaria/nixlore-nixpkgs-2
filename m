From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] gnuradio: Add missing runtime python packages
Date: Fri, 22 Oct 2021 10:23:08 +0000
Message-ID: <142557.patch.6e552641b70c@nixpkgs.nixlore.dev>
In-Reply-To: <142557@nixpkgs.nixlore.dev>
References: <142557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142557/commits/6e552641b70c5209ce2cad2ceda0ee787c811b65
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although they are not detected as missing during build.
---
 pkgs/applications/radio/gnuradio/3.8.nix     | 10 ++++++++++
 pkgs/applications/radio/gnuradio/default.nix | 14 ++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/pkgs/applications/radio/gnuradio/3.8.nix b/pkgs/applications/radio/gnuradio/3.8.nix
index fa4db241692f..459072cb3be1 100644
--- a/pkgs/applications/radio/gnuradio/3.8.nix
+++ b/pkgs/applications/radio/gnuradio/3.8.nix
@@ -107,6 +107,11 @@ let
       native = [
         swig
       ];
+      pythonRuntime = with python.pkgs; [
+        # For gr-perf-monitorx
+        matplotlib
+        networkx
+      ];
     };
     gnuradio-companion = {
       pythonRuntime = with python.pkgs; [
@@ -170,9 +175,14 @@ let
     };
     gr-utils = {
       cmakeEnableFlag = "GR_UTILS";
+      pythonRuntime = with python.pkgs; [
+        # For gr_plot
+        matplotlib
+      ];
     };
     gr-modtool = {
       pythonRuntime = with python.pkgs; [
+        setuptools
         click
         click-plugins
       ];
diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index ff2b0a6278b9..08bad6683962 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -105,6 +105,11 @@ let
       runtime = [
         libunwind
       ];
+      pythonRuntime = with python.pkgs; [
+        # For gr-perf-monitorx
+        matplotlib
+        networkx
+      ];
       cmakeEnableFlag = "GR_CTRLPORT";
     };
     gnuradio-companion = {
@@ -139,6 +144,10 @@ let
     gr-filter = {
       runtime = [ fftwFloat ];
       cmakeEnableFlag = "GR_FILTER";
+      pythonRuntime = with python.pkgs; [
+        scipy
+        pyqtgraph
+      ];
     };
     gr-analog = {
       cmakeEnableFlag = "GR_ANALOG";
@@ -181,9 +190,14 @@ let
     };
     gr-utils = {
       cmakeEnableFlag = "GR_UTILS";
+      pythonRuntime = with python.pkgs; [
+        # For gr_plot
+        matplotlib
+      ];
     };
     gr-modtool = {
       pythonRuntime = with python.pkgs; [
+        setuptools
         click
         click-plugins
       ];
