From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixVersions.nix_2_10: disable LTO in static builds
Date: Fri, 15 Jul 2022 19:04:21 +0000
Message-ID: <181625.patch.3775999effab@nixpkgs.nixlore.dev>
In-Reply-To: <181625@nixpkgs.nixlore.dev>
References: <181625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181625/commits/3775999effabea25a1dd5a758aed7bb6d337b2ef
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 07938f69a786..4fa52a64d1e7 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -167,7 +167,7 @@ self = stdenv.mkDerivation {
   ] ++ lib.optionals (!withLibseccomp) [
     # RISC-V support in progress https://github.com/seccomp/libseccomp/pull/50
     "--disable-seccomp-sandboxing"
-  ] ++ lib.optionals (atLeast210 && stdenv.cc.isGNU) [
+  ] ++ lib.optionals (atLeast210 && stdenv.cc.isGNU && !enableStatic) [
     "--enable-lto"
   ];
 
