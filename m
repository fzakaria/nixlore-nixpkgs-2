From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenvAdapters: don't use lib.optional with a list
Date: Tue, 04 Jul 2023 01:21:11 +0000
Message-ID: <241379.patch.34181be02483@nixpkgs.nixlore.dev>
In-Reply-To: <241379@nixpkgs.nixlore.dev>
References: <241379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241379/commits/34181be0248331fa3acd3dc4e4be01074cd731d3
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/adapters.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index f5fbbcc22805..3e66de48b4df 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -100,7 +100,7 @@ rec {
       NIX_CFLAGS_LINK = toString (finalAttrs.NIX_CFLAGS_LINK or "")
         + lib.optionalString (stdenv.cc.isGNU or false) " -static-libgcc";
       nativeBuildInputs = (finalAttrs.nativeBuildInputs or [])
-        ++ lib.optional stdenv.hasCC [
+        ++ lib.optionals stdenv.hasCC [
           (pkgs.buildPackages.makeSetupHook {
             name = "darwin-portable-libSystem-hook";
             substitutions = {
