From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] graalvm*: update meta.license
Date: Sun, 06 Mar 2022 23:21:51 +0000
Message-ID: <163077.patch.6af529080578@nixpkgs.nixlore.dev>
In-Reply-To: <163077@nixpkgs.nixlore.dev>
References: <163077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163077/commits/6af5290805783dadc9380928b6e920ea4fc4bb9c
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gpl2Classpath` is a deprecated identifier ;
use separate license and exception ids instead.
---
 .../compilers/graalvm/community-edition/mkGraal.nix           | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix b/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix
index ee016e71d312..a5242e132df3 100644
--- a/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix
@@ -318,7 +318,9 @@ let
       inherit platforms;
       homepage = "https://www.graalvm.org/";
       description = "High-Performance Polyglot VM";
-      license = with licenses; [ upl gpl2Classpath bsd3 ];
+      license = with licenses; [
+        upl /* AND */ gpl2Only /* WITH */ classpath-exception /* AND */ bsd3
+      ];
       maintainers = with maintainers; [
         bandresen
         volth
