From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/27] swiftpm: improve setup hook shell conditions
Date: Tue, 06 Sep 2022 08:32:38 +0000
Message-ID: <189977.patch.0e08b082b894@nixpkgs.nixlore.dev>
In-Reply-To: <189977@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977/commits/0e08b082b894e987e89acb32b38f68f32f65c3d0
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/swiftpm/setup-hook.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/swiftpm/setup-hook.sh b/pkgs/development/compilers/swift/swiftpm/setup-hook.sh
index 654887d930ca..160fbb1ccca3 100644
--- a/pkgs/development/compilers/swift/swiftpm/setup-hook.sh
+++ b/pkgs/development/compilers/swift/swiftpm/setup-hook.sh
@@ -19,7 +19,7 @@ swiftpmBuildPhase() {
     runHook postBuild
 }
 
-if [ -z "${dontUseSwiftpmBuild-}" -a -z "${buildPhase-}" ]; then
+if [ -z "${dontUseSwiftpmBuild-}" ] && [ -z "${buildPhase-}" ]; then
     buildPhase=swiftpmBuildPhase
 fi
 
@@ -44,7 +44,7 @@ swiftpmCheckPhase() {
     runHook postCheck
 }
 
-if [ -z "${dontUseSwiftpmCheck-}" -a -z "${checkPhase-}" ]; then
+if [ -z "${dontUseSwiftpmCheck-}" ] && [ -z "${checkPhase-}" ]; then
     checkPhase=swiftpmCheckPhase
 fi
 
