From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coqPackages.coq-extensible-records: enable for Coq 8.11 and 8.12
Date: Fri, 03 Jul 2020 07:00:37 +0000
Message-ID: <92139.patch.060c7121ac21@nixpkgs.nixlore.dev>
In-Reply-To: <92139@nixpkgs.nixlore.dev>
References: <92139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92139/commits/060c7121ac21290f52b4606d7b3f287c5cb3340e
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/coq-extensible-records/default.nix            | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/coq-extensible-records/default.nix b/pkgs/development/coq-modules/coq-extensible-records/default.nix
index 531c15287616..2c2840f77d47 100644
--- a/pkgs/development/coq-modules/coq-extensible-records/default.nix
+++ b/pkgs/development/coq-modules/coq-extensible-records/default.nix
@@ -23,6 +23,8 @@ let
       "8.8"  = versions.pre_8_9;
       "8.9"  = versions.post_8_9;
       "8.10" = versions.post_8_9;
+      "8.11" = versions.post_8_9;
+      "8.12" = versions.post_8_9;
     };
   param = params.${coq.coq-version};
 in
@@ -53,6 +55,6 @@ stdenv.mkDerivation rec {
   };
 
   passthru = {
-    compatibleCoqVersions = v: builtins.elem v [ "8.5" "8.6" "8.7" "8.8" "8.9" "8.10" ];
+    compatibleCoqVersions = stdenv.lib.flip builtins.hasAttr params;
   };
 }
