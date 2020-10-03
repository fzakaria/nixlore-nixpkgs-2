From: "Tristan Helmich (omniIT)" <tristan.helmich@omniit.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.localzone: Use dnspython_1
Date: Sat, 03 Oct 2020 18:13:15 +0000
Message-ID: <99496.patch.7a85f34d7a40@nixpkgs.nixlore.dev>
In-Reply-To: <99496@nixpkgs.nixlore.dev>
References: <99496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99496/commits/7a85f34d7a40d23a57ab8502d891cfa4fb782054
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

localzone is currently incompatible with dnspython 2
---
 pkgs/development/python-modules/localzone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/localzone/default.nix b/pkgs/development/python-modules/localzone/default.nix
index 3827c2972058..24b4dc840fb0 100644
--- a/pkgs/development/python-modules/localzone/default.nix
+++ b/pkgs/development/python-modules/localzone/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , buildPythonPackage
 , fetchFromGitHub
-, dnspython
+, dnspython_1
 , sphinx
 , pytest
 }:
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     sha256 = "154l7qglsm4jrhqddvlas8cgl9qm2z4dzihv05jmsyqjikcmfwk8";
   };
 
-  propagatedBuildInputs = [ dnspython sphinx ];
+  propagatedBuildInputs = [ dnspython_1 sphinx ];
 
   checkInputs = [ pytest ];
 
