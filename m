From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnutar: disable fortify3 hardening flag
Date: Sun, 30 Jul 2023 03:13:07 +0000
Message-ID: <246134.patch.1a4cb0825eb8@nixpkgs.nixlore.dev>
In-Reply-To: <246134@nixpkgs.nixlore.dev>
References: <246134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246134/commits/1a4cb0825eb86b6bcf8e83c626b59ffe3e6c5fb7
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/gnutar/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/archivers/gnutar/default.nix b/pkgs/tools/archivers/gnutar/default.nix
index 331d977147b2..ca68325d2177 100644
--- a/pkgs/tools/archivers/gnutar/default.nix
+++ b/pkgs/tools/archivers/gnutar/default.nix
@@ -49,6 +49,9 @@ stdenv.mkDerivation rec {
   doCheck = false; # fails
   doInstallCheck = false; # fails
 
+  # *** buffer overflow detected ***: terminated
+  hardeningDisable = [ "fortify3" ];
+
   meta = {
     description = "GNU implementation of the `tar' archiver";
     longDescription = ''
