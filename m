From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pip-build-hook.sh: set MAKEFLAGS before `pip wheel`
Date: Tue, 16 Aug 2022 00:54:09 +0000
Message-ID: <186874.patch.957d8b167bd8@nixpkgs.nixlore.dev>
In-Reply-To: <186874@nixpkgs.nixlore.dev>
References: <186874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186874/commits/957d8b167bd8a431f325af1232e600017b99d16f
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/pip-build-hook.sh            | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
index 745f02e8c9bc..7626502a3937 100644
--- a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
@@ -7,6 +7,13 @@ pipBuildPhase() {
 
     mkdir -p dist
     echo "Creating a wheel..."
+    # HACK: there's no standard option to build in parallel
+    # but the most common advice to build a given python project
+    # in parallel is to set MAKEFLAGS
+    # so set MAKEFLAGS so any project internally using make will do so
+    # stdenv's hook only sets MAKEFLAGS while calling make in its own phases
+    # so this is necessary to ensure it's set while running `pip wheel`
+    MAKEFLAGS="$MAKEFLAGS${enableParallelBuilding:+ -j$NIX_BUILD_CORES -l$NIX_BUILD_CORES}" \
     @pythonInterpreter@ -m pip wheel --verbose --no-index --no-deps --no-clean --no-build-isolation --wheel-dir dist .
     echo "Finished creating a wheel..."
 
