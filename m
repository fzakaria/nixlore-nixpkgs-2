From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pcsclite: add bashNonInteractive for the setup_spy.sh shebang
Date: Sun, 13 Dec 2026 20:23:18 +0000
Message-ID: <602000.patch.aff8d19d69dd@nixpkgs.nixlore.dev>
In-Reply-To: <602000@nixpkgs.nixlore.dev>
References: <602000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602000/commits/aff8d19d69ddfdd2ef0a370637a2c8bbc7852819
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcsclite/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pc/pcsclite/package.nix b/pkgs/by-name/pc/pcsclite/package.nix
index ef25e41e42d8..21d3c7675f7c 100644
--- a/pkgs/by-name/pc/pcsclite/package.nix
+++ b/pkgs/by-name/pc/pcsclite/package.nix
@@ -22,6 +22,7 @@
   polkitSupport ? false,
   nixosTests,
   runCommand,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -103,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of the installed share/doc/pcsc-lite/setup_spy.sh
     python3
   ]
   ++ lib.optionals systemdSupport [ systemdLibs ]
