From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] w3m: add bashNonInteractive for the w3mdict.cgi shebang
Date: Sun, 13 Dec 2026 20:20:15 +0000
Message-ID: <601996.patch.47fffd110e68@nixpkgs.nixlore.dev>
In-Reply-To: <601996@nixpkgs.nixlore.dev>
References: <601996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601996/commits/47fffd110e68d2bbd07c53056a43595ad3d25440
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/w3/w3m/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index 7cece3044edc..9fe50aa5ea51 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -6,6 +6,7 @@
   boehmgc,
   gettext,
   zlib,
+  bashNonInteractive,
   sslSupport ? true,
   openssl,
   graphicsSupport ? !stdenv.hostPlatform.isDarwin,
@@ -87,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     updateAutotoolsGnuConfigScriptsHook
   ];
   buildInputs = [
+    bashNonInteractive # Shebang of libexec/w3m/cgi-bin/w3mdict.cgi
     ncurses
     boehmgc
     zlib
