From: "Sebastian Walz" <sivizius@sivizius.eu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_adoptopenjdk-bin/jdk17:_Added_jdk/jre-openj9_as_thr?= =?utf-8?q?ow-dummy\nAll_other_jdk-versions_have_jdk/jre-openj9_set_and_mk?= =?utf-8?q?Adoptopenjdk_in_pkgs/top-level/java-packages.nix:31_expect_it_i?= =?utf-8?q?n_lines_42=E2=80=9343._In_contrast_to_throw,_which_can_be_catch?= =?utf-8?q?ed_in_tryEval,_accessing_a_missing_attribute_of_a_set_aborts_un?= =?utf-8?q?recoverable._Another_solution_would_be_to_handle_this_in_mkAdop?= =?utf-8?q?topenjdk.?=
Date: Wed, 05 Apr 2023 20:44:39 +0000
Message-ID: <224871.patch.c1594132d627@nixpkgs.nixlore.dev>
In-Reply-To: <224871@nixpkgs.nixlore.dev>
References: <224871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224871/commits/c1594132d62720de45789ba82ca6b4ff5104dbfd
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/adoptopenjdk-bin/jdk17-darwin.nix | 2 ++
 pkgs/development/compilers/adoptopenjdk-bin/jdk17-linux.nix  | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk17-darwin.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk17-darwin.nix
index d9309d9ce0b0..37e3d20b8142 100644
--- a/pkgs/development/compilers/adoptopenjdk-bin/jdk17-darwin.nix
+++ b/pkgs/development/compilers/adoptopenjdk-bin/jdk17-darwin.nix
@@ -6,4 +6,6 @@ in
 {
   jdk-hotspot = import ./jdk-darwin-base.nix { sourcePerArch = sources.openjdk17.mac.jdk.hotspot; };
   jre-hotspot = import ./jdk-darwin-base.nix { sourcePerArch = sources.openjdk17.mac.jre.hotspot; };
+  jdk-openj9 = throw "openjdk17 on darwin is missing jdk-openj9";
+  jre-openj9 = throw "openjdk17 on darwin is missing jre-openj9";
 }
diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk17-linux.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk17-linux.nix
index e069a8521d72..ed43438406bc 100644
--- a/pkgs/development/compilers/adoptopenjdk-bin/jdk17-linux.nix
+++ b/pkgs/development/compilers/adoptopenjdk-bin/jdk17-linux.nix
@@ -7,4 +7,6 @@ in
 {
   jdk-hotspot = import ./jdk-linux-base.nix { sourcePerArch = sources.openjdk17.${variant}.jdk.hotspot; };
   jre-hotspot = import ./jdk-linux-base.nix { sourcePerArch = sources.openjdk17.${variant}.jre.hotspot; };
+  jdk-openj9 = throw "openjdk17 on linux is missing jdk-openj9";
+  jre-openj9 = throw "openjdk17 on linux is missing jre-openj9";
 }
