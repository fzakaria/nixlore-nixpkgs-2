From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages.localzone: Use dnspython_1"
Date: Sun, 04 Oct 2020 15:08:35 +0000
Message-ID: <99567.patch.d6a700d91ef3@nixpkgs.nixlore.dev>
In-Reply-To: <99567@nixpkgs.nixlore.dev>
References: <99567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99567/commits/d6a700d91ef3b122d1303bdba89844e0d626531d
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a different version of a package in `python-packages.nix` is not allowed
because this can lead to multiple versions in a closure, which Python
cannot deal with.

This reverts commit 7a85f34d7a40d23a57ab8502d891cfa4fb782054.
---
 pkgs/development/python-modules/localzone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/localzone/default.nix b/pkgs/development/python-modules/localzone/default.nix
index 24b4dc840fb0..3827c2972058 100644
--- a/pkgs/development/python-modules/localzone/default.nix
+++ b/pkgs/development/python-modules/localzone/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , buildPythonPackage
 , fetchFromGitHub
-, dnspython_1
+, dnspython
 , sphinx
 , pytest
 }:
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     sha256 = "154l7qglsm4jrhqddvlas8cgl9qm2z4dzihv05jmsyqjikcmfwk8";
   };
 
-  propagatedBuildInputs = [ dnspython_1 sphinx ];
+  propagatedBuildInputs = [ dnspython sphinx ];
 
   checkInputs = [ pytest ];
 
