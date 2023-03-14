From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python310Packages.sshfs: add pythonImportsCheck
Date: Tue, 14 Mar 2023 09:21:55 +0000
Message-ID: <221138.patch.ee1ebad37e09@nixpkgs.nixlore.dev>
In-Reply-To: <221138@nixpkgs.nixlore.dev>
References: <221138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221138/commits/ee1ebad37e097322ecebeb876e615e0e58470a31
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sshfs/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/sshfs/default.nix b/pkgs/development/python-modules/sshfs/default.nix
index 09f56297835e..b34033d0c1ea 100644
--- a/pkgs/development/python-modules/sshfs/default.nix
+++ b/pkgs/development/python-modules/sshfs/default.nix
@@ -26,6 +26,10 @@ buildPythonPackage rec {
     fsspec
   ];
 
+  pythonImportsCheck = [
+    "sshfs"
+  ];
+
   meta = with lib; {
     description = "SSH/SFTP implementation for fsspec";
     homepage = "https://pypi.org/project/sshfs/${version}";
