From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/66] python3Packages.py7zr: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:41 +0000
Message-ID: <601992.patch.e1a1ce15bc45@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/e1a1ce15bc458d5d92452d335962b08a4a08d4d0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py7zr/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
index 06a17b7e635b..93741e50247e 100644
--- a/pkgs/development/python-modules/py7zr/default.nix
+++ b/pkgs/development/python-modules/py7zr/default.nix
@@ -57,6 +57,8 @@ buildPythonPackage rec {
     "inflate64"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     py-cpuinfo
     pytest-benchmark
