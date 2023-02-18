From: "PoweredByPie" <poweredbypie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zls: Run pre/post install hooks
Date: Sat, 18 Feb 2023 07:53:09 +0000
Message-ID: <216923.patch.48956a029e03@nixpkgs.nixlore.dev>
In-Reply-To: <216923@nixpkgs.nixlore.dev>
References: <216923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216923/commits/48956a029e0303581a33987ece37cfe2734a73cd
X-GitHub-Login: poweredbypie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases.
---
 pkgs/development/tools/language-servers/zls/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/language-servers/zls/default.nix b/pkgs/development/tools/language-servers/zls/default.nix
index c68f80ceb24e..ef96258354b2 100644
--- a/pkgs/development/tools/language-servers/zls/default.nix
+++ b/pkgs/development/tools/language-servers/zls/default.nix
@@ -21,7 +21,9 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
     zig build -Drelease-safe -Dcpu=baseline --prefix $out install
+    runHook postInstall
   '';
 
   meta = with lib; {
