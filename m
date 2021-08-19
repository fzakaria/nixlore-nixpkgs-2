From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python39Packages.rq: add import check
Date: Thu, 19 Aug 2021 17:35:25 +0000
Message-ID: <134833.patch.566823e49394@nixpkgs.nixlore.dev>
In-Reply-To: <134833@nixpkgs.nixlore.dev>
References: <134833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134833/commits/566823e49394a672541d568e9cdd553481340e52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rq/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index c634aedce1ae..abed10521d92 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -15,6 +15,8 @@ buildPythonPackage rec {
   # test require a running redis rerver, which is something we can't do yet
   doCheck = false;
 
+  pythonImportsCheck = [ "rq" ];
+
   propagatedBuildInputs = [ click redis ];
 
   meta = with lib; {
