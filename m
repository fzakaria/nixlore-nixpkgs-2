From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] dafny: fix build by simulating gradle
Date: Sat, 29 Apr 2023 23:15:38 +0000
Message-ID: <229008.patch.a3c2acc931fc@nixpkgs.nixlore.dev>
In-Reply-To: <229008@nixpkgs.nixlore.dev>
References: <229008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229008/commits/a3c2acc931fca975bd51aa0a07180036bfb75c2c
X-GitHub-Login: whonore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/dotnet-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index 53d9d51ad4c6..5688a6800e67 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -183,6 +183,14 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
       sha256 = "1knv6zvpq0bnngmlwkcqgjpdkqsgbiihs6a0cycb8ssn18s4ippr";
     };
 
+    postPatch = ''
+      cp ${pkgs.writeScript "fake-gradlew-for-dafny" ''
+        mkdir -p build/libs/
+        javac $(find -name "*.java" | grep "^./src/main") -d classes
+        jar cf build/libs/DafnyRuntime.jar -C classes dafny
+      ''} Source/DafnyRuntime/DafnyRuntimeJava/gradlew
+    '';
+
     preBuild = ''
       ln -s ${pkgs.z3} Binaries/z3
     '';
