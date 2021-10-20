From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] graalvm-ce: fix nix-shell incantation order on update.sh
Date: Wed, 20 Oct 2021 17:20:32 +0000
Message-ID: <142388.patch.60e61073917c@nixpkgs.nixlore.dev>
In-Reply-To: <142388@nixpkgs.nixlore.dev>
References: <142388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142388/commits/60e61073917cc474bc9ed8e78e71b5b689bedafc
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/graalvm/community-edition/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/update.sh b/pkgs/development/compilers/graalvm/community-edition/update.sh
index 9b54faa87e84..c821c83a59c8 100755
--- a/pkgs/development/compilers/graalvm/community-edition/update.sh
+++ b/pkgs/development/compilers/graalvm/community-edition/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -p curl -i bash coreutils nix curl jq gnused
+#!nix-shell -p coreutils curl nix jq gnused -i bash
 
 set -eou pipefail
 
