From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] chiaki: (explicitly) disable failing installCheckPhase
Date: Thu, 31 Mar 2022 23:20:49 +0000
Message-ID: <166730.patch.25345956f63d@nixpkgs.nixlore.dev>
In-Reply-To: <166730@nixpkgs.nixlore.dev>
References: <166730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166730/commits/25345956f63db75944ce22a7c3a4a39cabe0deb1
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing it in the future, might make sense, but for now just be clear what's executed/not.
---
 pkgs/games/chiaki/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/chiaki/default.nix b/pkgs/games/chiaki/default.nix
index 29ac2d0da3e3..88fd6c10283e 100644
--- a/pkgs/games/chiaki/default.nix
+++ b/pkgs/games/chiaki/default.nix
@@ -52,6 +52,7 @@ mkDerivation rec {
 
   doCheck = true;
 
+  doInstallCheck = false; # error, can't connect to display
   installCheckPhase = "$out/bin/chiaki --help";
 
   meta = with lib; {
