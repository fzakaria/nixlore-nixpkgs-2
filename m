From: "qbg" <qbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mathematica: Install desktop items
Date: Sun, 28 Nov 2021 01:12:56 +0000
Message-ID: <147641.patch.97da277f1731@nixpkgs.nixlore.dev>
In-Reply-To: <147641@nixpkgs.nixlore.dev>
References: <147641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147641/commits/97da277f17313357cf38f1a2e744fdc1e42aa168
X-GitHub-Login: qbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install the desktop items so users can launch Mathematica from their desktop environment, notebooks are associated with Mathematica, etc.
---
 pkgs/applications/science/math/mathematica/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index 10301f062e57..34e3aaa14382 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -92,6 +92,10 @@ stdenv.mkDerivation rec {
     sed -i -e 's/^PATH=/# PATH=/' MathInstaller
     sed -i -e 's/\/bin\/bash/\/bin\/sh/' MathInstaller
 
+    # Install the desktop items
+    sed -i -e 's/Executables\/Mathematica/..\/..\/bin\/mathematica/' MathInstaller
+    export XDG_DATA_HOME="$out/share"
+
     echo "=== Running MathInstaller ==="
     ./MathInstaller -auto -createdir=y -execdir=$out/bin -targetdir=$out/libexec/Mathematica -silent
 
