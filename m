From: "Leon Schuermann" <leon@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] tpm2-abrmd: separate checkPhase dependencies into checkInputs
Date: Tue, 16 Jun 2020 11:25:21 +0000
Message-ID: <90599.patch.b988f61a26a6@nixpkgs.nixlore.dev>
In-Reply-To: <90599@nixpkgs.nixlore.dev>
References: <90599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90599/commits/b988f61a26a6e7ff3c39c2fc702cd15f693c6d08
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tpm2-abrmd/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/tpm2-abrmd/default.nix b/pkgs/tools/security/tpm2-abrmd/default.nix
index d45ab1ef07f7..d4a86e0ce665 100644
--- a/pkgs/tools/security/tpm2-abrmd/default.nix
+++ b/pkgs/tools/security/tpm2-abrmd/default.nix
@@ -15,7 +15,8 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config makeWrapper autoreconfHook autoconf-archive which ];
-  buildInputs = [ tpm2-tss glib dbus cmocka ];
+  buildInputs = [ tpm2-tss glib dbus ];
+  checkInputs = [ cmocka ];
 
   enableParallelBuilding = true;
 
