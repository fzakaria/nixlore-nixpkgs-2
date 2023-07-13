From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scons: allow skipping all phases
Date: Thu, 13 Jul 2023 01:24:04 +0000
Message-ID: <243181.patch.6acade6e4835@nixpkgs.nixlore.dev>
In-Reply-To: <243181@nixpkgs.nixlore.dev>
References: <243181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243181/commits/6acade6e48351b9ac5909da7760d56e21cfd1553
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful during mixed builds, like openvino, where scons is called from
within cmake.
---
 pkgs/development/tools/build-managers/scons/setup-hook.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/scons/setup-hook.sh b/pkgs/development/tools/build-managers/scons/setup-hook.sh
index 67358ee843d1..c710834c91e7 100644
--- a/pkgs/development/tools/build-managers/scons/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/scons/setup-hook.sh
@@ -72,7 +72,7 @@ sconsCheckPhase() {
     runHook postCheck
 }
 
-if [ -z "${buildPhase-}" ]; then
+if [ -z "${dontUseSconsBuild-}" -a -z "${buildPhase-}" ]; then
     buildPhase=sconsBuildPhase
 fi
 
@@ -80,6 +80,6 @@ if [ -z "${dontUseSconsInstall-}" -a -z "${installPhase-}" ]; then
     installPhase=sconsInstallPhase
 fi
 
-if [ -z "${checkPhase-}" ]; then
+if [ -z "${dontUseSconsCheck-}" -a -z "${checkPhase-}" ]; then
     checkPhase=sconsCheckPhase
 fi
