From: "octodi" <127038896+octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Delete pkgs/by-name/am/amap/package.nix
Date: Sun, 01 Oct 2023 06:20:37 +0000
Message-ID: <258344.patch.ec774cb17e54@nixpkgs.nixlore.dev>
In-Reply-To: <258344@nixpkgs.nixlore.dev>
References: <258344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258344/commits/ec774cb17e545ef1cd615d5fcce981848a1f420d
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amap/package.nix | 40 --------------------------------
 1 file changed, 40 deletions(-)
 delete mode 100644 pkgs/by-name/am/amap/package.nix

diff --git a/pkgs/by-name/am/amap/package.nix b/pkgs/by-name/am/amap/package.nix
deleted file mode 100644
index bee6d779d5c3..000000000000
--- a/pkgs/by-name/am/amap/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib
-, stdenv
-, pkgs
-, fetchFromGitLab
-}:
-
-stdenv.mkDerivation rec {
-  pname = "amap";
-  version = "5.4-4kali3";
-
-  src = fetchFromGitLab {
-    group = "kalilinux";
-    owner = "packages";
-    repo = "amap";
-    rev = "kali/${version}";
-    hash = "sha256-lLx9oeSgGpDl3FfKxaVQzZoEwrCPrBHM6MGIKAD5h4U=";
-  };
-
-  configurePhase = ''
-    ./configure --prefix=$out
-  '';
-
-  nativeBuildInputs = with pkgs; [
-    autoconf
-    automake
-  ];
-
-  buildInputs = with pkgs; [
-    libuecc
-  ];
-
-  meta = with lib; {
-    description = "A next generation scanning tool";
-    homepage = "https://gitlab.com/kalilinux/packages/amap";
-    changelog = "https://gitlab.com/packages/amap/-/blob/${src.rev}/CHANGES";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ octodi ];
-    mainProgram = "amap";
-  };
-}
