From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] Prepend packaged libraries to rpath
Date: Sat, 26 Jun 2021 23:33:54 +0000
Message-ID: <128262.patch.c52a52282b23@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262/commits/c52a52282b23a7d0e9e42b1b7ae71466481c7de5
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/aws-client-vpn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
index f3bf367f1991..000d8d71eae0 100644
--- a/pkgs/applications/networking/aws-client-vpn/default.nix
+++ b/pkgs/applications/networking/aws-client-vpn/default.nix
@@ -63,11 +63,11 @@ stdenv.mkDerivation rec {
     in
     ''
       for file in ${lib.concatMapStringsSep " " (s: ''"$out/awsvpnclient/${s}"'') executables}; do
-        patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" --set-rpath ${libPath} "$file"
+        patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" --set-rpath $out/awsvpnclient:${libPath} "$file"
       done
 
       while IFS= read -r -d $'\0' file; do
-        patchelf --set-rpath ${libPath} "$file"
+        patchelf --set-rpath $out/awsvpnclient:${libPath} "$file"
       done < <(find $out/awsvpnclient -name '*.so' -print0)
 
       for file in ${lib.concatMapStringsSep " " (s: ''"$out/awsvpnclient/${s}"'') entryPoints}; do
