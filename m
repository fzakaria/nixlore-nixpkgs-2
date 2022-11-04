From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_steam-tui:_0.1.0_=E2=86=92_unstable-2022-12-24?=
Date: Fri, 04 Nov 2022 15:04:24 +0000
Message-ID: <199532.patch.91a54ff02353@nixpkgs.nixlore.dev>
In-Reply-To: <199532@nixpkgs.nixlore.dev>
References: <199532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199532/commits/91a54ff02353ec2591c454c7dcf74db4d703f5fe
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would have bumped to 0.2.1, but it had issues build with Nix fixed
right after the release (or at least made easier, but I didn’t read too
far into it). This version covers the fix plus a rendering issue as well
as swapping the TUI engines & deduplication.
---
 pkgs/games/steam-tui/default.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/steam-tui/default.nix b/pkgs/games/steam-tui/default.nix
index 63deb3b969ce..fbb8f45db647 100644
--- a/pkgs/games/steam-tui/default.nix
+++ b/pkgs/games/steam-tui/default.nix
@@ -2,28 +2,36 @@
 , rustPlatform
 , steamcmd
 , fetchFromGitHub
-, steam-run
+, openssl
+, pkg-config
 , runtimeShell
+, steam-run
 , withWine ? false
 , wine
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "steam-tui";
-  version = "0.1.0";
+  # 0.2.1 has build issues for the tests a later commit cleaned up
+  # (additional unreleased enchancements have been added as well)
+  version = "unstable-2022-12-24";
 
   src = fetchFromGitHub {
     owner = "dmadisetti";
     repo = pname;
-    rev = version;
-    sha256 = "sha256-UTXYlPecv0MVonr9zZwfwopfC/Fdch/ZSCxqgUsem40=";
+    rev = "236a3b592c23d576730f6c168db33affb7dbff5a";
+    sha256 = "czNId8LBaI8T6ot/1xG/xfS34DMwpAC47WglGNLJF+8=";
   };
 
-  cargoSha256 = "sha256-VYBzwDLSV4N4qt2dNgIS399T2HIbPTdQ2rDIeheLlfo=";
+  cargoSha256 = "M7AOlfzRhmhDKYJCG9R9iJUtpgmI8I24wUTh4cI9S/c=";
 
-  buildInputs = [ steamcmd ]
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl steamcmd ]
     ++ lib.optional withWine wine;
 
+  checkFlags = [ "--skip=impure" ];
+
   preFixup = ''
     mv $out/bin/steam-tui $out/bin/.steam-tui-unwrapped
     cat > $out/bin/steam-tui <<EOF
