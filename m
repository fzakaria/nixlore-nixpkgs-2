From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Revert "uhd: fix cross"
Date: Mon, 17 Apr 2023 16:45:47 +0000
Message-ID: <226676.patch.9c8a86d52f66@nixpkgs.nixlore.dev>
In-Reply-To: <226676@nixpkgs.nixlore.dev>
References: <226676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226676/commits/9c8a86d52f66d64cb5d268398fd5269a3cbb024b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ec1631a06f864c5303c86f63862e5bc3c4ee3e67.

It was merged too fast, without giving a chance to maintainers to
suggest the changes in the upcoming commits.
---
 pkgs/applications/radio/uhd/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/radio/uhd/default.nix b/pkgs/applications/radio/uhd/default.nix
index 476a954f8181..b810af6e2ea6 100644
--- a/pkgs/applications/radio/uhd/default.nix
+++ b/pkgs/applications/radio/uhd/default.nix
@@ -93,7 +93,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
-    python3
   ]
     # If both enableLibuhd_Python_api and enableUtils are off, we don't need
     # pythonEnv in buildInputs as it's a 'build' dependency and not a runtime
