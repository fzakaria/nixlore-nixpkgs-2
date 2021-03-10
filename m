From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27Packages.datadog: fix evaluation
Date: Wed, 10 Mar 2021 12:29:27 +0000
Message-ID: <115760.patch.0fcf2841e279@nixpkgs.nixlore.dev>
In-Reply-To: <115760@nixpkgs.nixlore.dev>
References: <115760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115760/commits/0fcf2841e279b37dd9113760f74f32544cf99fa7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest-vcr and vcrpy indirectly depend on construct which doesn't
support python 2.7, breaking the evaluation for python27Packages.datadog.

Having this package evaluate is desireable since this breaks most
notably nixops. This breakage was introduced in
5c7461478b3b0fcfa315876fd3ec915242d68566 and not caught by CI.
---
 pkgs/development/python-modules/datadog/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/datadog/default.nix b/pkgs/development/python-modules/datadog/default.nix
index 4a1bddfe3692..167c778f2a88 100644
--- a/pkgs/development/python-modules/datadog/default.nix
+++ b/pkgs/development/python-modules/datadog/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
+, isPy27
 , decorator
 , requests
 , typing
@@ -32,6 +33,7 @@ buildPythonPackage rec {
     ++ lib.optional (pythonOlder "3.5") typing
     ++ lib.optional (pythonOlder "3.0") configparser;
 
+  doCheck = !isPy27;
   checkInputs = [
     click
     freezegun
