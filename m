From: "Kai Borowiak" <quartoxuna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Update pkgs/development/python-modules/restinstance/default.nix
Date: Fri, 01 Sep 2023 09:00:35 +0000
Message-ID: <252734.patch.1f5cecaad218@nixpkgs.nixlore.dev>
In-Reply-To: <252734@nixpkgs.nixlore.dev>
References: <252734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252734/commits/1f5cecaad218cf2a46d6a672c5b76a4a4c82d93a
X-GitHub-Login: quartoxuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build: add format and version restriction for derivation

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/restinstance/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/restinstance/default.nix b/pkgs/development/python-modules/restinstance/default.nix
index 5063733dac662..ebefe44aac325 100644
--- a/pkgs/development/python-modules/restinstance/default.nix
+++ b/pkgs/development/python-modules/restinstance/default.nix
@@ -8,6 +8,9 @@
 buildPythonPackage rec {
   pname = "restinstance";
   version = "1.3.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "asyrjasalo";
