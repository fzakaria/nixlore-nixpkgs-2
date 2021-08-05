From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <laszlo.vasko@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.pyunbound: `patchElf` only works on `linux` platform
Date: Thu, 05 Aug 2021 19:38:05 +0000
Message-ID: <132811.patch.86621f1fe25f@nixpkgs.nixlore.dev>
In-Reply-To: <132811@nixpkgs.nixlore.dev>
References: <132811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132811/commits/86621f1fe25f6337cf34edafa4d031075a4c5a80
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/unbound/python.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/networking/unbound/python.nix b/pkgs/tools/networking/unbound/python.nix
index a453456daddf..a141d85b7fce 100644
--- a/pkgs/tools/networking/unbound/python.nix
+++ b/pkgs/tools/networking/unbound/python.nix
@@ -57,6 +57,9 @@ in stdenv.mkDerivation rec {
     $out/bin/unbound-anchor -l | tail --lines=+2 - > $out/etc/${pname}/root.key
     # We don't need anything else
     rm -fR $out/bin $out/share $out/include $out/etc/unbound
+  ''
+  # patchelf is only available on Linux and no patching is needed on darwin
+  + lib.optionalString stdenv.isLinux ''
     patchelf --replace-needed libunbound.so.8 $out/${python.sitePackages}/libunbound.so.8 $out/${python.sitePackages}/_unbound.so
   '';
 
