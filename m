From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pahole: 1.24-unstable-2023-03-02 -> 1.25
Date: Mon, 17 Apr 2023 22:08:50 +0000
Message-ID: <226723.patch.78b368588342@nixpkgs.nixlore.dev>
In-Reply-To: <226723@nixpkgs.nixlore.dev>
References: <226723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226723/commits/78b36858834236df0d1bfab693fd20ee559c0f0f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use released tarball with latest DWARF changes support.

Changes: https://lore.kernel.org/bpf/ZDG4qxirpIfmbiip@kernel.org/T/
---
 pkgs/development/tools/misc/pahole/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/misc/pahole/default.nix b/pkgs/development/tools/misc/pahole/default.nix
index 4bbd7b7e9c13..3c78c53e839b 100644
--- a/pkgs/development/tools/misc/pahole/default.nix
+++ b/pkgs/development/tools/misc/pahole/default.nix
@@ -2,11 +2,10 @@
 
 stdenv.mkDerivation rec {
   pname = "pahole";
-  # Can switch back to release tags if they can build linux_testing.
-  version = "1.24-unstable-2023-03-02";
+  version = "1.25";
   src = fetchzip {
-    url = "https://git.kernel.org/pub/scm/devel/pahole/pahole.git/snapshot/pahole-a9498899109d3be14f17abbc322a8f55a1067bee.tar.gz";
-    sha256 = "xEKA6Fz6NaxNqSggvgswCU+7LlezGSNrK7cmt2JYv1Y=";
+    url = "https://git.kernel.org/pub/scm/devel/pahole/pahole.git/snapshot/pahole-${version}.tar.gz";
+    hash = "sha256-s0YVT2UnMSO8jS/4XCt06wNPV4czHH6bmZRy/snO3jg=";
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
