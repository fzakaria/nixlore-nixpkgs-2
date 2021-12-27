From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] vte: fix darwin build
Date: Mon, 27 Dec 2021 15:49:25 +0000
Message-ID: <152348.patch.e2c5e2739677@nixpkgs.nixlore.dev>
In-Reply-To: <152348@nixpkgs.nixlore.dev>
References: <152348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152348/commits/e2c5e273967716cb95845413d9ed4600165a93c4
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vte/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
index 16a800110942..f113081cc24d 100644
--- a/pkgs/development/libraries/vte/default.nix
+++ b/pkgs/development/libraries/vte/default.nix
@@ -78,6 +78,8 @@ stdenv.mkDerivation rec {
 
   mesonFlags = lib.optionals (!systemdSupport) [
     "-D_systemd=false"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "-D_b_symbolic_functions=false"
   ];
 
   postPatch = ''
