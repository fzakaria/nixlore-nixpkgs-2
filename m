From: "amnore" <me@markle.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/tools/networking/openresolv/default.nix
Date: Tue, 06 Jun 2023 11:07:46 +0000
Message-ID: <236255.patch.17ad94eabdb7@nixpkgs.nixlore.dev>
In-Reply-To: <236255@nixpkgs.nixlore.dev>
References: <236255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236255/commits/17ad94eabdb752ced56c636c31f472ec187415b7
X-GitHub-Login: amnore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/openresolv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openresolv/default.nix b/pkgs/tools/networking/openresolv/default.nix
index fc48177d401c..4afe034e273f 100644
--- a/pkgs/tools/networking/openresolv/default.nix
+++ b/pkgs/tools/networking/openresolv/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     wrapProgram "$out/sbin/resolvconf" \
-      --set PATH "${coreutils}/bin:${gnused}/bin:${dbus}/bin"
+      --prefix PATH "${lib.makeBinPath [ coreutils gnused dbus ]}"
   '';
 
   meta = {
