From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] gnuplot: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:24 +0000
Message-ID: <146601.patch.09eae9481f10@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/09eae9481f10bb5caff96d355f94b32e9d0055d5
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/by-name/gn/gnuplot/set-gdfontpath-from-fontconfig.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnuplot/set-gdfontpath-from-fontconfig.sh b/pkgs/by-name/gn/gnuplot/set-gdfontpath-from-fontconfig.sh
index 92ad2e97b5b4..e2c92071f542 100644
--- a/pkgs/by-name/gn/gnuplot/set-gdfontpath-from-fontconfig.sh
+++ b/pkgs/by-name/gn/gnuplot/set-gdfontpath-from-fontconfig.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 p=( $(fc-list : file | sed "s@/[^/]*: @@" | sort -u) )
 IFS=:
 export GDFONTPATH="${GDFONTPATH}${GDFONTPATH:+:}${p[*]}"
