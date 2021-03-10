From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.dateparser: dropped support for Python 2.7
Date: Wed, 10 Mar 2021 22:38:42 +0000
Message-ID: <115843.patch.fc9322a7291b@nixpkgs.nixlore.dev>
In-Reply-To: <115843@nixpkgs.nixlore.dev>
References: <115843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115843/commits/fc9322a7291b177ba8be48f745a426222e439a75
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dateparser/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dateparser/default.nix b/pkgs/development/python-modules/dateparser/default.nix
index 2a80523a6560..6884c00988f0 100644
--- a/pkgs/development/python-modules/dateparser/default.nix
+++ b/pkgs/development/python-modules/dateparser/default.nix
@@ -20,6 +20,8 @@ buildPythonPackage rec {
   pname = "dateparser";
   version = "1.0.0";
 
+  disabled = !isPy3k;
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "159cc4e01a593706a15cd4e269a0b3345edf3aef8bf9278a57dac8adf5bf1e4a";
