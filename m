From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ubi_reader: 0.8.5 -> 0.8.9
Date: Mon, 22 May 2023 20:03:09 +0000
Message-ID: <233481.patch.9ef718e9d1ae@nixpkgs.nixlore.dev>
In-Reply-To: <233481@nixpkgs.nixlore.dev>
References: <233481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233481/commits/9ef718e9d1aea94bab1fa83358d8c45907fad12e
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Repository ownership was transferred to `onekey-sec`[^1].
- Packaging now uses `Poetry`
- `python-lzo` is switched to `lzallright`

[^1]: https://github.com/onekey-sec/ubi_reader/discussions/74
---
 pkgs/tools/filesystems/ubi_reader/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/filesystems/ubi_reader/default.nix b/pkgs/tools/filesystems/ubi_reader/default.nix
index 0d2e059b78f0..2bbcc9b901ad 100644
--- a/pkgs/tools/filesystems/ubi_reader/default.nix
+++ b/pkgs/tools/filesystems/ubi_reader/default.nix
@@ -5,24 +5,25 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "ubi_reader";
-  version = "0.8.5";
-  format = "setuptools";
+  version = "0.8.9";
+  format = "pyproject";
 
   src = fetchFromGitHub {
-    owner = "jrspruitt";
+    owner = "onekey-sec";
     repo = pname;
-    rev = "v${version}-master";
-    hash = "sha256-tjQs1F9kcFrC9FDkfdnax0C8O8Bg7blkpL7GU56eeWU=";
+    rev = "v${version}";
+    hash = "sha256-04HwzkonPzzWfX8VE//fMoVv5ggAS+61zx2W8VEUIy4=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [ python-lzo ];
+  nativeBuildInputs = with python3.pkgs; [ poetry-core ];
+  propagatedBuildInputs = with python3.pkgs; [ lzallright ];
 
   # There are no tests in the source
   doCheck = false;
 
   meta = with lib; {
     description = "Collection of Python scripts for reading information about and extracting data from UBI and UBIFS images";
-    homepage = "https://github.com/jrspruitt/ubi_reader";
+    homepage = "https://github.com/onekey-sec/ubi_reader";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ vlaci ];
   };
