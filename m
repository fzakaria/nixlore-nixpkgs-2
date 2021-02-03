From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doas: don't configure pamdir
Date: Wed, 03 Feb 2021 08:33:47 +0000
Message-ID: <111718.patch.408b107b0cae@nixpkgs.nixlore.dev>
In-Reply-To: <111718@nixpkgs.nixlore.dev>
References: <111718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111718/commits/408b107b0cae3687bf87b6b300dacaf51bdd76d5
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the future, doas won't ship PAM files (see
https://github.com/Duncaen/OpenDoas/commit/cfa9f0d3b306d6c1287ec4f2aa42be29de66c9de),
and we already configure PAM in the doas module. Configuring the pamdir
serves no purpose.
---
 pkgs/tools/security/doas/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/security/doas/default.nix b/pkgs/tools/security/doas/default.nix
index 7da3b8e9f068..f88abbd7e1ba 100644
--- a/pkgs/tools/security/doas/default.nix
+++ b/pkgs/tools/security/doas/default.nix
@@ -25,7 +25,6 @@ stdenv.mkDerivation rec {
   configureFlags = [
     (lib.optionalString withTimestamp "--with-timestamp") # to allow the "persist" setting
     (lib.optionalString (!withPAM) "--without-pam")
-    "--pamdir=${placeholder "out"}/etc/pam.d"
   ];
 
   patches = [
