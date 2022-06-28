From: "bootstrap-prime" <bootstrap.prime@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] pcsclite: use systemdMinimal to avoid dep cycle
Date: Tue, 28 Jun 2022 18:43:26 +0000
Message-ID: <179472.patch.dad557524a85@nixpkgs.nixlore.dev>
In-Reply-To: <179472@nixpkgs.nixlore.dev>
References: <179472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179472/commits/dad557524a8572426d03640c6f7b193027dac51a
X-GitHub-Login: bootstrap-prime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pcsclite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
index bcc7163bec2f..e5f26bca5612 100644
--- a/pkgs/tools/security/pcsclite/default.nix
+++ b/pkgs/tools/security/pcsclite/default.nix
@@ -8,7 +8,7 @@
 , python3
 , dbus
 , polkit
-, systemd
+, systemdMinimal
 , IOKit
 }:
 
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook autoconf-archive pkg-config perl ];
 
   buildInputs = [ python3 ]
-    ++ lib.optionals stdenv.isLinux [ dbus polkit systemd ]
+    ++ lib.optionals stdenv.isLinux [ dbus polkit systemdMinimal ]
     ++ lib.optionals stdenv.isDarwin [ IOKit ];
 
   meta = with lib; {
