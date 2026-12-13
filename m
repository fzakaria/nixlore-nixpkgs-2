From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] avahi: add bashNonInteractive for the action script shebangs
Date: Sun, 13 Dec 2026 20:14:11 +0000
Message-ID: <601993.patch.40303598b0aa@nixpkgs.nixlore.dev>
In-Reply-To: <601993@nixpkgs.nixlore.dev>
References: <601993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601993/commits/40303598b0aa7e062d1955b50c924df4ec3a80b8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avahi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/av/avahi/package.nix b/pkgs/by-name/av/avahi/package.nix
index c5524e9dfdcb..2d5d4aa564ba 100644
--- a/pkgs/by-name/av/avahi/package.nix
+++ b/pkgs/by-name/av/avahi/package.nix
@@ -13,6 +13,7 @@
   glib,
   autoconf-archive,
   autoreconfHook,
+  bashNonInteractive,
   libiconv,
   libevent,
   libeventSupport ? true,
@@ -210,6 +211,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of the installed etc/avahi action scripts
     libdaemon
     dbus
     expat
