From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] centrifugo: disable webtransport test on darwin
Date: Sun, 13 Dec 2026 20:01:55 +0000
Message-ID: <601987.patch.1d9023663525@nixpkgs.nixlore.dev>
In-Reply-To: <601987@nixpkgs.nixlore.dev>
References: <601987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601987/commits/1d9023663525128abdb2e35b9b7f5baf3a34b433
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/centrifugo/package.nix | 92 ++++++++++++++------------
 1 file changed, 51 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/ce/centrifugo/package.nix b/pkgs/by-name/ce/centrifugo/package.nix
index ad91bc2a803d..92de069c1916 100644
--- a/pkgs/by-name/ce/centrifugo/package.nix
+++ b/pkgs/by-name/ce/centrifugo/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
@@ -14,54 +15,63 @@ let
     "425599:eyJrIjoi"
     + "OWJhMTcyZGNjN2FkYjEzM2E1OTQwZjIyMTU3MTBjMjUyYzAyZWE2MSIsIm4iOiJVc2FnZSBTdGF0cyIsImlkIjo2NDUzOTN9";
 in
-buildGoModule (finalAttrs: {
-  pname = "centrifugo";
-  version = "6.9.6";
+buildGoModule (
+  finalAttrs:
+  {
+    pname = "centrifugo";
+    version = "6.9.6";
 
-  src = fetchFromGitHub {
-    owner = "centrifugal";
-    repo = "centrifugo";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-Tx64oIRGVymqhMHZ8xv8axhAiENbMszna1uj9gdSteE=";
-  };
+    src = fetchFromGitHub {
+      owner = "centrifugal";
+      repo = "centrifugo";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-Tx64oIRGVymqhMHZ8xv8axhAiENbMszna1uj9gdSteE=";
+    };
 
-  vendorHash = "sha256-Ps9twv+q0looN4WHr4wYof1ri/Xy99M13zMpZDItLOQ=";
+    vendorHash = "sha256-Ps9twv+q0looN4WHr4wYof1ri/Xy99M13zMpZDItLOQ=";
 
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=github.com/centrifugal/centrifugo/v6/internal/build.Version=${finalAttrs.version}"
-    "-X=github.com/centrifugal/centrifugo/v6/internal/build.UsageStatsEndpoint=${statsEndpoint}"
-    "-X=github.com/centrifugal/centrifugo/v6/internal/build.UsageStatsToken=${statsToken}"
-  ];
+    ldflags = [
+      "-s"
+      "-w"
+      "-X=github.com/centrifugal/centrifugo/v6/internal/build.Version=${finalAttrs.version}"
+      "-X=github.com/centrifugal/centrifugo/v6/internal/build.UsageStatsEndpoint=${statsEndpoint}"
+      "-X=github.com/centrifugal/centrifugo/v6/internal/build.UsageStatsToken=${statsToken}"
+    ];
 
-  excludedPackages = [
-    "./internal/gen/api"
-  ];
+    excludedPackages = [
+      "./internal/gen/api"
+    ];
 
-  __darwinAllowLocalNetworking = true;
+    __darwinAllowLocalNetworking = true;
 
-  passthru = {
-    updateScript = nix-update-script { };
-    tests = {
-      inherit (nixosTests) centrifugo;
-      version = testers.testVersion {
-        package = centrifugo;
-        command = "centrifugo version";
-        version = "v${finalAttrs.version}";
+    passthru = {
+      updateScript = nix-update-script { };
+      tests = {
+        inherit (nixosTests) centrifugo;
+        version = testers.testVersion {
+          package = centrifugo;
+          command = "centrifugo version";
+          version = "v${finalAttrs.version}";
+        };
       };
     };
-  };
 
-  meta = {
-    description = "Scalable real-time messaging server";
-    homepage = "https://centrifugal.dev";
-    changelog = "https://github.com/centrifugal/centrifugo/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.asl20;
-    maintainers = [
-      lib.maintainers.tie
-      lib.maintainers.valodim
+    meta = {
+      description = "Scalable real-time messaging server";
+      homepage = "https://centrifugal.dev";
+      changelog = "https://github.com/centrifugal/centrifugo/releases/tag/v${finalAttrs.version}";
+      license = lib.licenses.asl20;
+      maintainers = [
+        lib.maintainers.tie
+        lib.maintainers.valodim
+      ];
+      mainProgram = "centrifugo";
+    };
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    checkFlags = [
+      # QUIC over loopback is denied by the sandbox
+      "-skip=^TestWebTransportWithLogMiddleware$"
     ];
-    mainProgram = "centrifugo";
-  };
-})
+  }
+)
