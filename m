From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/42] gita: fix tests
Date: Mon, 03 Jan 2022 20:17:09 +0000
Message-ID: <153386.patch.8c5582b6c45c@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386/commits/8c5582b6c45cc61d71c6ed20f4fa7d7916c457dd
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/gita/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/gita/default.nix b/pkgs/applications/version-management/git-and-tools/gita/default.nix
index de390b62a5c0..c7924f195310 100644
--- a/pkgs/applications/version-management/git-and-tools/gita/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/gita/default.nix
@@ -29,7 +29,7 @@ buildPythonApplication rec {
   postUnpack = ''
     for case in "\n" ""; do
         substituteInPlace ${src.name}/tests/test_main.py \
-         --replace "'gita$case'" "'source$case'"
+         --replace "'gita$case'" "'${src.name}$case'"
     done
   '';
 
