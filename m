From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] pkgs/anki-bin: include version in package name
Date: Thu, 12 Aug 2021 06:40:16 +0000
Message-ID: <133591.patch.f01deea7c90a@nixpkgs.nixlore.dev>
In-Reply-To: <133591@nixpkgs.nixlore.dev>
References: <133591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133591/commits/f01deea7c90a0960c07589223409d7bd5296b80a
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is primarily so that `readlink -f $(which anki)` includes the
version number.
---
 pkgs/games/anki/bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
index a3867c9390d6..3a3194af5977 100644
--- a/pkgs/games/anki/bin.nix
+++ b/pkgs/games/anki/bin.nix
@@ -35,7 +35,7 @@ let
 in
 
 if stdenv.isLinux then buildFHSUserEnv (appimageTools.defaultFhsEnvArgs // {
-  name = "anki";
+  name = "${pname}-${version}";
 
   runScript = writeShellScript "anki-wrapper.sh" ''
     # Wayland support is broken, disable via ENV variable
