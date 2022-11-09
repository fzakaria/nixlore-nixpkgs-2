From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcsclite: fix darwin build
Date: Wed, 09 Nov 2022 00:35:18 +0000
Message-ID: <200307.patch.aa061bbf530c@nixpkgs.nixlore.dev>
In-Reply-To: <200307@nixpkgs.nixlore.dev>
References: <200307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200307/commits/aa061bbf530c54e4fbc6de89a297d94a27279e35
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pcsclite/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
index a4ade683b136..5fa91974475b 100644
--- a/pkgs/tools/security/pcsclite/default.nix
+++ b/pkgs/tools/security/pcsclite/default.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals stdenv.isLinux [
     "--enable-ipcdir=/run/pcscd"
     "--with-systemdsystemunitdir=${placeholder "bin"}/lib/systemd/system"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "--disable-libsystemd"
   ];
 
   postConfigure = ''
