From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: try to better guess meta.mainProgram
Date: Sun, 11 Jun 2023 07:12:21 +0000
Message-ID: <237156.patch.fe37b0f30220@nixpkgs.nixlore.dev>
In-Reply-To: <237156@nixpkgs.nixlore.dev>
References: <237156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237156/commits/fe37b0f30220f21a69db7b442d51e26429b6ac73
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise nix will guess it from (p)name which contains "-wrapper".
Fixes #235585

(cherry picked from commit 295ff35f2410dff5fb897567abe3b13fa621a2df)
---
 pkgs/build-support/cc-wrapper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index bbcbaa58437b..982b49d27fe6 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -612,5 +612,6 @@ stdenv.mkDerivation {
         lib.attrByPath ["meta" "description"] "System C compiler" cc_
         + " (wrapper script)";
       priority = 10;
+      mainProgram = if name != "" then name else ccName;
   };
 }
