From: "mathew prokos" <mathew.prokos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! fwup: fix darwin #165167 by removing unused dependencies
Date: Mon, 21 Mar 2022 21:11:40 +0000
Message-ID: <165172.patch.0bd38c47a23f@nixpkgs.nixlore.dev>
In-Reply-To: <165172@nixpkgs.nixlore.dev>
References: <165172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165172/commits/0bd38c47a23fb334e7a17420f113c09bff8685b0
X-GitHub-Login: mathewprokos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fwup/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fwup/default.nix b/pkgs/tools/misc/fwup/default.nix
index 8078a97fd0d7..3a49a9309e61 100644
--- a/pkgs/tools/misc/fwup/default.nix
+++ b/pkgs/tools/misc/fwup/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     coreutils
     unzip
     zip
-  ] ++ lib.optionals (!stdenv.isDarwin) [
+  ] ++ lib.optionals doCheck [
     mtools
     dosfstools
   ];
