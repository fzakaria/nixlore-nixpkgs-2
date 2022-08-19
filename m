From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cosmoc: update flags
Date: Fri, 19 Aug 2022 09:01:42 +0000
Message-ID: <187412.patch.37e18a40ac8b@nixpkgs.nixlore.dev>
In-Reply-To: <187412@nixpkgs.nixlore.dev>
References: <187412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187412/commits/37e18a40ac8baed1a56b985859cbfaf2075a7298
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cosmoc/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/cosmoc/default.nix b/pkgs/development/tools/cosmoc/default.nix
index f1e80d91df55..e64cf02e9f7e 100644
--- a/pkgs/development/tools/cosmoc/default.nix
+++ b/pkgs/development/tools/cosmoc/default.nix
@@ -8,18 +8,19 @@ stdenv.mkDerivation {
   dontUnpack = true;
   dontBuild = true;
 
+  # compiler arguments based on upstream README.md
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
     cat <<EOF >$out/bin/cosmoc
     #!${stdenv.shell}
     exec ${stdenv.cc}/bin/${stdenv.cc.targetPrefix}gcc \
-      -O -static -nostdlib -nostdinc -fno-pie -no-pie -mno-red-zone \
+      -Os -static -nostdlib -nostdinc -fno-pie -no-pie -mno-red-zone \
+      -fno-omit-frame-pointer -pg -mnop-mcount -mno-tls-direct-seg-refs \
       "\$@" \
-      -Wl,--gc-sections -Wl,-z,max-page-size=0x1000 \
-      -fuse-ld=bfd -Wl,-T,${cosmopolitan}/lib/ape.lds \
+      -fuse-ld=bfd -Wl,-T,${cosmopolitan}/lib/ape.lds -Wl,--gc-sections \
       -include ${cosmopolitan}/include/cosmopolitan.h \
-      ${cosmopolitan}/lib/{crt.o,ape.o,cosmopolitan.a}
+      ${cosmopolitan}/lib/{crt.o,ape-no-modify-self.o,cosmopolitan.a}
     EOF
     chmod +x $out/bin/cosmoc
     runHook postInstall
