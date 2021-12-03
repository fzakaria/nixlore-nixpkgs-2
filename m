From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault-bin: set dontStrip for darwin
Date: Fri, 03 Dec 2021 21:52:55 +0000
Message-ID: <148523.patch.cdd50ed08ef2@nixpkgs.nixlore.dev>
In-Reply-To: <148523@nixpkgs.nixlore.dev>
References: <148523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148523/commits/cdd50ed08ef272afcfde71d6975cf676273f7f48
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

immediately errors unless this is set
---
 pkgs/tools/security/vault/vault-bin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/vault/vault-bin.nix b/pkgs/tools/security/vault/vault-bin.nix
index b67d63938c95..bc1ecfd692cc 100644
--- a/pkgs/tools/security/vault/vault-bin.nix
+++ b/pkgs/tools/security/vault/vault-bin.nix
@@ -47,6 +47,8 @@ in stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  dontStrip = stdenv.isDarwin;
+
   meta = with lib; {
     homepage = "https://www.vaultproject.io";
     description = "A tool for managing secrets, this binary includes the UI";
