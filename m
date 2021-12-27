From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.homeassistant: build homeassistant package
Date: Mon, 27 Dec 2021 10:45:06 +0000
Message-ID: <152331.patch.0856fadd06e3@nixpkgs.nixlore.dev>
In-Reply-To: <152331@nixpkgs.nixlore.dev>
References: <152331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152331/commits/0856fadd06e3eed94b2b6d74f0515c6754c33bb9
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This creates homeassistant as an importable package, to be used outside of the
home-assistant server package (for example in external custom components).
---
 pkgs/servers/home-assistant/default.nix | 7 +++++--
 pkgs/top-level/python-packages.nix      | 5 +++++
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 5e5026901b08..f73bf1ba987d 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -20,7 +20,10 @@
 , packageOverrides ? self: super: {}
 
 # Skip pip install of required packages on startup
-, skipPip ? true }:
+, skipPip ? true
+
+# Whether to build a python package instead of an application
+, buildPackage ? false }:
 
 let
   defaultOverrides = [
@@ -254,7 +257,7 @@ let
   # Don't forget to run parse-requirements.py after updating
   hassVersion = "2021.12.4";
 
-in with py.pkgs; buildPythonApplication rec {
+in with py.pkgs; (if buildPackage then buildPythonPackage else buildPythonApplication) rec {
   pname = "homeassistant";
   version = assert (componentPackages.version == hassVersion); hassVersion;
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d35623b12c50..d1a8cc55101a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3656,6 +3656,11 @@ in {
 
   holoviews = callPackage ../development/python-modules/holoviews { };
 
+  homeassistant = callPackage ../servers/home-assistant {
+    buildPackage = true;
+    python3 = python;
+  };
+
   homeassistant-pyozw = callPackage ../development/python-modules/homeassistant-pyozw { };
 
   homeconnect = callPackage ../development/python-modules/homeconnect { };
