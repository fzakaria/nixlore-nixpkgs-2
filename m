From: "JBetz" <joebetz91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] optional -> optionals
Date: Sat, 04 Feb 2023 03:40:51 +0000
Message-ID: <214474.patch.a9b5cd3c1690@nixpkgs.nixlore.dev>
In-Reply-To: <214474@nixpkgs.nixlore.dev>
References: <214474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214474/commits/a9b5cd3c169036281ab6046c6bb5e8ccb5db0a8c
X-GitHub-Login: JBetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/portaudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
index 107ecbe039ce..e599cdf44eb6 100644
--- a/pkgs/development/libraries/portaudio/default.nix
+++ b/pkgs/development/libraries/portaudio/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
   nativeBuildInputs = [ pkg-config which ];
-  buildInputs = [ libjack2 ] ++ lib.optional withALSA [ alsa-lib ];
+  buildInputs = [ libjack2 ] ++ lib.optionals withALSA [ alsa-lib ];
 
   configureFlags = [ "--disable-mac-universal" "--enable-cxx" ];
 
