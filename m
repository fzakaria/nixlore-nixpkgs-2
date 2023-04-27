From: "Sebastian Walz" <sivizius@sivizius.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] adoptopenjdk-bin/jdk17: Added jdk/jre-openj9 as throw-dummy
Date: Thu, 27 Apr 2023 13:48:07 +0000
Message-ID: <228530.patch.6dc2cb72d2f1@nixpkgs.nixlore.dev>
In-Reply-To: <228530@nixpkgs.nixlore.dev>
References: <228530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228530/commits/6dc2cb72d2f102a0e9ea718f0cc421fcb96c58ac
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All other jdk-versions have jdk/jre-openj9 set and mkAdoptopenjdk in pkgs/top-level/java-packages.nix:31 expect it in lines 42–43. In contrast to throw, which can be cought in tryEval, accessing a missing attribute of a set aborts unrecoverable. Another solution would be to handle this in mkAdoptopenjdk.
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
