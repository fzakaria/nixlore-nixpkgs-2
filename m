From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] x16-rom: mark as broken on aarch64-darwin
Date: Tue, 09 Aug 2022 02:28:56 +0000
Message-ID: <185744.patch.326a0fda1721@nixpkgs.nixlore.dev>
In-Reply-To: <185744@nixpkgs.nixlore.dev>
References: <185744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185744/commits/326a0fda17218da1bb8bc72039871547549980aa
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/commanderx16/rom.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/emulators/commanderx16/rom.nix b/pkgs/applications/emulators/commanderx16/rom.nix
index 7290413d5012..202a21206410 100644
--- a/pkgs/applications/emulators/commanderx16/rom.nix
+++ b/pkgs/applications/emulators/commanderx16/rom.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.bsd2;
     maintainers = with maintainers; [ AndersonTorres ];
     inherit (cc65.meta) platforms;
+    broken = with stdenv; isDarwin && isAarch64;
   };
 
   passthru = {
