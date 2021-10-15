From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] waf: set strictDeps = true; in hopes of avoiding regressions to cross-compiling
Date: Fri, 15 Oct 2021 23:48:30 +0000
Message-ID: <141821.patch.1fdcd4231366@nixpkgs.nixlore.dev>
In-Reply-To: <141821@nixpkgs.nixlore.dev>
References: <141821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141821/commits/1fdcd4231366ad1dca043b1e8837975a2daef7d7
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/waf/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/build-managers/waf/default.nix b/pkgs/development/tools/build-managers/waf/default.nix
index 7169a4ac0802..2b1b265198ea 100644
--- a/pkgs/development/tools/build-managers/waf/default.nix
+++ b/pkgs/development/tools/build-managers/waf/default.nix
@@ -32,6 +32,9 @@ stdenv.mkDerivation rec {
     install -D waf $out/bin/waf
   '';
 
+  # Avoid regressions to cross-compiling
+  strictDeps = true;
+
   meta = with lib; {
     description = "Meta build system";
     homepage    = "https://waf.io";
