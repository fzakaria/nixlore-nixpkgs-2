From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] hyper-haskell: use electron.exec to run electron
Date: Wed, 03 Aug 2022 20:24:21 +0000
Message-ID: <185050.patch.c59908c156f7@nixpkgs.nixlore.dev>
In-Reply-To: <185050@nixpkgs.nixlore.dev>
References: <185050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185050/commits/c59908c156f76732dca11bcb6830a5482ee38261
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/haskell/hyper-haskell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/haskell/hyper-haskell/default.nix b/pkgs/development/tools/haskell/hyper-haskell/default.nix
index 2b3fb76903e5..4662ef837685 100644
--- a/pkgs/development/tools/haskell/hyper-haskell/default.nix
+++ b/pkgs/development/tools/haskell/hyper-haskell/default.nix
@@ -39,7 +39,7 @@ in stdenvNoCC.mkDerivation rec {
     cat > $out/bin/hyper-haskell <<EOF
     #!${runtimeShell}
     export PATH="${binPath}:\$PATH"
-    exec ${electron}/bin/electron $out/app "\$@"
+    exec ${electron.exec} $out/app "\$@"
     EOF
     chmod 755 $out/bin/hyper-haskell
   '';
