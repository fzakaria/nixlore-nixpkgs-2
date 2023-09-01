From: "Kai Borowiak" <quartoxuna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Update pkgs/development/python-modules/restinstance/default.nix
Date: Fri, 01 Sep 2023 09:00:33 +0000
Message-ID: <252734.patch.157d4783a684@nixpkgs.nixlore.dev>
In-Reply-To: <252734@nixpkgs.nixlore.dev>
References: <252734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252734/commits/157d4783a684aded9356c24faf4a2dc22e443e63
X-GitHub-Login: quartoxuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build: add pythonImportsCheck

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/restinstance/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/restinstance/default.nix b/pkgs/development/python-modules/restinstance/default.nix
index e1ff91678275d..d30f522a1c006 100644
--- a/pkgs/development/python-modules/restinstance/default.nix
+++ b/pkgs/development/python-modules/restinstance/default.nix
@@ -22,6 +22,9 @@ buildPythonPackage rec {
     nox -s test
   '';
 
+  pythonImportsCheck = [
+    "REST"
+  ];
   meta = with lib; {
     description = "Robot Framework library for RESTful JSON APIs";
     homepage = "https://asyrjasalo.github.io/RESTinstance";
