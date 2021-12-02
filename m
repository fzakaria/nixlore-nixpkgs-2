From: "qbg" <qbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mathematica: Install desktop items
Date: Thu, 02 Dec 2021 13:21:26 +0000
Message-ID: <148273.patch.0a9579764655@nixpkgs.nixlore.dev>
In-Reply-To: <148273@nixpkgs.nixlore.dev>
References: <148273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148273/commits/0a9579764655dc30dadb2117ceed8bf74f08db3b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install the desktop items so users can launch Mathematica from their desktop environment, notebooks are associated with Mathematica, etc.

(cherry picked from commit 97da277f17313357cf38f1a2e744fdc1e42aa168)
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
 
