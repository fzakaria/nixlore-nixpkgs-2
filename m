From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio: Disable runtime update checks
Date: Wed, 17 May 2023 06:10:13 +0000
Message-ID: <232356.patch.42a300293d4e@nixpkgs.nixlore.dev>
In-Reply-To: <232356@nixpkgs.nixlore.dev>
References: <232356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232356/commits/42a300293d4ed4e433abe9e66c4f1746b6aec3a5
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update checkers probe the network and the update instructions it
outputs are not even applicable when using the Nix package.
---
 pkgs/development/embedded/platformio/core.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
index e02e76e3ccce..f6cac3f4f1fa 100644
--- a/pkgs/development/embedded/platformio/core.nix
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -30,6 +30,9 @@ with python3.pkgs; buildPythonApplication rec {
     substitute platformio/package/manifest/schema.py platformio/package/manifest/schema.py \
       --subst-var-by SPDX_LICENSE_LIST_DATA '${spdx-license-list-data.json}'
 
+    # Disable update checks at runtime
+    substituteInPlace platformio/maintenance.py --replace '    check_platformio_upgrade()' ""
+
     substituteInPlace setup.py \
       --replace 'aiofiles==%s" % ("0.8.0" if PY36 else "22.1.*")' 'aiofiles"' \
       --replace 'starlette==%s" % ("0.19.1" if PY36 else "0.23.*")' 'starlette"' \
