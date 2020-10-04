From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "Merge pull request #99496 from fadenb/localzone_dnspython_downgrade"
Date: Sun, 04 Oct 2020 15:08:43 +0000
Message-ID: <99568.patch.6530c10bcd0a@nixpkgs.nixlore.dev>
In-Reply-To: <99568@nixpkgs.nixlore.dev>
References: <99568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99568/commits/6530c10bcd0a762a165b299af6b7f331b7108905
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1d122a89cf5f70daa8caf996d543a0e71473eed5, reversing
changes made to 4304c709af6c1b6d96c3bc7a833a33e4cf93f9cc.

Quoting FRidh:
> Libraries cannot use a different version. If it is not compatible with the
> current dnspython it needs to be marked as broken.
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
 
