From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/tests: Add cacert
Date: Mon, 31 Jul 2023 21:00:37 +0000
Message-ID: <246438.patch.63f53c951fbc@nixpkgs.nixlore.dev>
In-Reply-To: <246438@nixpkgs.nixlore.dev>
References: <246438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246438/commits/63f53c951fbc7110b6d6e918a649a54531f03d4c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible solution to

    > libc++abi: terminating with uncaught exception of type nix::SysError: error: getting status of /nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt: Operation not permitted
---
 lib/path/tests/default.nix | 1 +
 lib/tests/release.nix      | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/path/tests/default.nix b/lib/path/tests/default.nix
index 50d40cdfa476..f137c8e3248f 100644
--- a/lib/path/tests/default.nix
+++ b/lib/path/tests/default.nix
@@ -15,6 +15,7 @@ pkgs.runCommand "lib-path-tests" {
     nix
     jq
     bc
+    pkgs.cacert
   ];
 } ''
   # Needed to make Nix evaluation work
diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index 531986025083..460c7a7dc8fe 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -23,6 +23,7 @@ let
         })
       ];
       nativeBuildInputs = [
+        pkgs.cacert
         nix
       ];
       strictDeps = true;
