From: "sg2002" <sg2002@gmx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.orjson: disable tests on i686
Date: Sun, 20 Nov 2022 17:47:05 +0000
Message-ID: <202063.patch.426bfc6918d4@nixpkgs.nixlore.dev>
In-Reply-To: <202063@nixpkgs.nixlore.dev>
References: <202063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202063/commits/426bfc6918d4bb222f51f9a27730cbf5daf9ecdc
X-GitHub-Login: sg2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/orjson/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index d649d6ccbbac..3d6b54f81644 100644
--- a/pkgs/development/python-modules/orjson/default.nix
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -54,6 +54,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ pname ];
 
+  # Enable when the upstream is fixed:
+  # https://github.com/ijl/orjson/issues/320
+  doCheck = !stdenv.hostPlatform.isi686;
+
   meta = with lib; {
     description = "Fast, correct Python JSON library supporting dataclasses, datetimes, and numpy";
     homepage = "https://github.com/ijl/orjson";
