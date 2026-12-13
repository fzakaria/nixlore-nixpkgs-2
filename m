From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fex: disable nixpkgs-update
Date: Sun, 13 Dec 2026 08:52:01 +0000
Message-ID: <601748.patch.0d98f9f4fa65@nixpkgs.nixlore.dev>
In-Reply-To: <601748@nixpkgs.nixlore.dev>
References: <601748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601748/commits/0d98f9f4fa65863bd2191c7618702ba20fc4e49b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fe/fex/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index 75d128a394e3..f2bd559e145d 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -101,6 +101,8 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "fex";
   version = "2612.1";
 
+  # The update bot builds on x86_64-linux, where this package is unavailable
+  # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "FEX-Emu";
     repo = "FEX";
