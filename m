From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenith: re-enable aarch64
Date: Fri, 22 May 2020 17:12:47 +0000
Message-ID: <88616.patch.ff2e83370d70@nixpkgs.nixlore.dev>
In-Reply-To: <88616@nixpkgs.nixlore.dev>
References: <88616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88616/commits/ff2e83370d703b2b36f44c261d0f53ba867de7b3
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/zenith/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/zenith/default.nix b/pkgs/tools/system/zenith/default.nix
index b7912f44cdd6..5df0b3364f74 100644
--- a/pkgs/tools/system/zenith/default.nix
+++ b/pkgs/tools/system/zenith/default.nix
@@ -15,12 +15,15 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = stdenv.lib.optionals stdenv.isDarwin [ IOKit ];
 
+  preBuild = ''
+    export CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER=gcc
+  '';
+
   meta = with stdenv.lib; {
     description = "Sort of like top or htop but with zoom-able charts, network, and disk usage";
     homepage = "https://github.com/bvaisvil/zenith";
     license = licenses.mit;
     maintainers = with maintainers; [ bbigras ];
-    # doesn't build on aarch64 https://github.com/bvaisvil/zenith/issues/19
-    platforms = platforms.x86;
+    platforms = platforms.all;
   };
 }
