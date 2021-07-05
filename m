From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] pythonPackages.certifi: does not support python2
Date: Mon, 05 Jul 2021 18:30:45 +0000
Message-ID: <129356.patch.e5ecc9fbfd3e@nixpkgs.nixlore.dev>
In-Reply-To: <129356@nixpkgs.nixlore.dev>
References: <129356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129356/commits/e5ecc9fbfd3e169cce346523aeb895bfd7177997
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support was officially dropped in
https://github.com/certifi/python-certifi/commit/5efdd48f719d9c3c7c8f9a812da2256d088eab78

(cherry picked from commit 7748af9fff7867dc7c413c762b36793537b6cf47)
---
 pkgs/development/python-modules/certifi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/certifi/default.nix b/pkgs/development/python-modules/certifi/default.nix
index d0ae968b0bef..e21719245c8a 100644
--- a/pkgs/development/python-modules/certifi/default.nix
+++ b/pkgs/development/python-modules/certifi/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, isPy27
 , fetchFromGitHub
 , pytestCheckHook
 }:
@@ -8,6 +9,8 @@ buildPythonPackage rec {
   pname = "certifi";
   version = "2021.05.30";
 
+  disabled = isPy27;
+
   src = fetchFromGitHub {
     owner = pname;
     repo = "python-certifi";
