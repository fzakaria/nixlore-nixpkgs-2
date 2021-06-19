From: "Vincenzo Mantova" <xworld21@users.sf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] texlive.combine: add missing lines of language.def
Date: Sat, 19 Jun 2021 19:01:49 +0000
Message-ID: <127489.patch.14209b138348@nixpkgs.nixlore.dev>
In-Reply-To: <127489@nixpkgs.nixlore.dev>
References: <127489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127489/commits/14209b138348d6fdf5253e4229408b6999c69940
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/combine.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index fc35b7f43eb2..c1e99a3ed3ac 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -127,9 +127,11 @@ in (buildEnv {
     script =
       writeText "hyphens.sed" (
         # pick up the header
-        "1,/^% from/p;"
+        "1,/^% from/p;\n"
         # pick up all sections matching packages that we combine
         + lib.concatMapStrings (pname: "/^% from ${pname}:$/,/^%/p;\n") pnames
+        # pick up footer (for language.def)
+        + "/^%%% No changes may be made beyond this point.$/,$p;\n"
       );
   in ''
     (
