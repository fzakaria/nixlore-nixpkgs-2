From: "FedX" <FedX-sudo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Delete default.nix
Date: Fri, 01 Apr 2022 19:19:26 +0000
Message-ID: <166857.patch.44b5cc4f86c1@nixpkgs.nixlore.dev>
In-Reply-To: <166857@nixpkgs.nixlore.dev>
References: <166857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166857/commits/44b5cc4f86c1d7c6f597cfa90a11effcaff80826
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/aeskeyfind/default.nix | 29 ----------------------
 1 file changed, 29 deletions(-)
 delete mode 100644 pkgs/tools/security/aeskeyfind/default.nix

diff --git a/pkgs/tools/security/aeskeyfind/default.nix b/pkgs/tools/security/aeskeyfind/default.nix
deleted file mode 100644
index d6a03e1424cc..000000000000
--- a/pkgs/tools/security/aeskeyfind/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-}:
-
-stdenv.mkDerivation rec {
-  pname = "aeskeyfind";
-  version = "1.0";
-
-  src = fetchurl {
-    url = "https://citpsite.s3.amazonaws.com/memory-content/src/aeskeyfind-${version}.tar.gz";
-    sha256 = "sha256-FBflwbYehruVJ9sfW+4ZlaDuqCR12zy8iA4Ev3Bgg+Q=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    cp aeskeyfind $out/bin
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Locates 128-bit and 256-bit AES keys in a captured memory image";
-    homepage = "https://citp.princeton.edu/our-work/memory/";
-    maintainers = with maintainers; [ fedx-sudo ];
-  };
-
-}
-
