From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers/scripts/rebuild-amount.sh: add basic example
Date: Mon, 13 Sep 2021 22:27:05 +0000
Message-ID: <137695.patch.304e71499355@nixpkgs.nixlore.dev>
In-Reply-To: <137695@nixpkgs.nixlore.dev>
References: <137695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137695/commits/304e71499355ffb7be9b48253a064b28e1795735
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not clear if script should be used against HEAD or HEAD^.
Let's have a copyable example.
---
 maintainers/scripts/rebuild-amount.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/maintainers/scripts/rebuild-amount.sh b/maintainers/scripts/rebuild-amount.sh
index cc6a7014ef80..ff57c95587b8 100755
--- a/maintainers/scripts/rebuild-amount.sh
+++ b/maintainers/scripts/rebuild-amount.sh
@@ -10,9 +10,16 @@ fi
 
 if [ "$#" != 1 ] && [ "$#" != 2 ]; then
 	cat <<-EOF
-	Usage: $0 [--print] commit-spec [commit-spec]
+	Usage: $0 [--print] from-commit-spec [to-commit-spec]
 	    You need to be in a git-controlled nixpkgs tree.
 	    The current state of the tree will be used if the second commit is missing.
+
+	    Examples:
+	      effect of latest commit:
+	          $ $0 HEAD^
+	          $ $0 --print HEAD^
+	      effect of the whole patch series for 'staging' branch:
+	          $ $0 origin/staging staging
 	EOF
 	exit 1
 fi
