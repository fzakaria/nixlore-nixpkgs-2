From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chrony: Allow running as root
Date: Tue, 04 Oct 2022 12:31:22 +0000
Message-ID: <194408.patch.7c64c18260d5@nixpkgs.nixlore.dev>
In-Reply-To: <194408@nixpkgs.nixlore.dev>
References: <194408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194408/commits/7c64c18260d51a8603dc58122aa522079cf83c87
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way we can run as an unprivileged user and use AmbientCapabilities
rather than giving the daemon everything.
---
 pkgs/tools/networking/chrony/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/chrony/default.nix b/pkgs/tools/networking/chrony/default.nix
index 585117b5cc73..18210174e28d 100644
--- a/pkgs/tools/networking/chrony/default.nix
+++ b/pkgs/tools/networking/chrony/default.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs test
+    substituteInPlace main.c --replace 'LOG_FATAL("Not superuser")' '((void)0)'
   '';
 
   buildInputs = [ readline texinfo nss nspr gnutls ]
