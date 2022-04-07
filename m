From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages: add pyparsing_2
Date: Thu, 07 Apr 2022 10:28:47 +0000
Message-ID: <167678.patch.b53fe9589f13@nixpkgs.nixlore.dev>
In-Reply-To: <167678@nixpkgs.nixlore.dev>
References: <167678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167678/commits/b53fe9589f1325c4f95d2c02556bbfdab87d6cd2
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for RoboMachine
(https://github.com/mkorpela/RoboMachine/issues/28).
---
 pkgs/top-level/python-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c4e8713119fd..aeeccc0f08c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7465,6 +7465,16 @@ in {
 
   pyparsing = callPackage ../development/python-modules/pyparsing { };
 
+  pyparsing_2 = self.pyparsing.overridePythonAttrs (old: rec {
+    version = "2.4.7";
+    src = pkgs.fetchFromGitHub {
+      owner = "pyparsing";
+      repo = "pyparsing";
+      rev = "pyparsing_${version}";
+      sha256 = "14pfy80q2flgzjcx8jkracvnxxnr59kjzp3kdm5nh232gk1v6g6h";
+    };
+  });
+
   pyparted = callPackage ../development/python-modules/pyparted { };
 
   pypass = callPackage ../development/python-modules/pypass { };
