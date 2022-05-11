From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Explain variable definitions
Date: Wed, 11 May 2022 05:57:52 +0000
Message-ID: <172452.patch.6708c94845c8@nixpkgs.nixlore.dev>
In-Reply-To: <172452@nixpkgs.nixlore.dev>
References: <172452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172452/commits/6708c94845c870681493f915ce9e87233a12b8bf
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mold/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
index 03389556e741..fac67e2ab200 100644
--- a/pkgs/development/tools/mold/default.nix
+++ b/pkgs/development/tools/mold/default.nix
@@ -31,9 +31,14 @@ stdenv.mkDerivation rec {
   LTO = 1;
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
+  # The next three variables are substituted into the script scaffold below.
+  # add-flags.sh; add-hardening.sh; ld-wrapper.sh; utils.bash
   suffixSalt = lib.replaceStrings ["-" "."] ["_" "_"] stdenv.targetPlatform.config;
+  # utils.bash
   wrapperName = "MOLD_WRAPPER";
+  # ld-wrapper.sh; utils.bash
   coreutils_bin = lib.getBin coreutils;
+
   postInstall = let
     targetPrefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (stdenv.targetPlatform.config + "-");
   in ''
