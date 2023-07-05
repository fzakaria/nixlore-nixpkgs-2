From: "holyparzival" <holyparzival@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restic: add fish completions
Date: Wed, 05 Jul 2023 18:13:17 +0000
Message-ID: <241735.patch.ff781b9ae8cc@nixpkgs.nixlore.dev>
In-Reply-To: <241735@nixpkgs.nixlore.dev>
References: <241735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241735/commits/ff781b9ae8cce85479f8c1958e2712bd6c195ae1
X-GitHub-Login: HolyParzival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/restic/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/restic/default.nix b/pkgs/tools/backup/restic/default.nix
index b60ea95302b6..28379107ada7 100644
--- a/pkgs/tools/backup/restic/default.nix
+++ b/pkgs/tools/backup/restic/default.nix
@@ -34,9 +34,10 @@ buildGoModule rec {
   '' + lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
     $out/bin/restic generate \
       --bash-completion restic.bash \
+      --fish-completion restic.fish \
       --zsh-completion restic.zsh \
       --man .
-    installShellCompletion restic.{bash,zsh}
+    installShellCompletion restic.{bash,fish,zsh}
     installManPage *.1
   '';
 
