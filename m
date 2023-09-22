From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] lib.systems: elaborate Go platforms
Date: Fri, 22 Sep 2023 20:43:59 +0000
Message-ID: <256761.patch.d913190a9f27@nixpkgs.nixlore.dev>
In-Reply-To: <256761@nixpkgs.nixlore.dev>
References: <256761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256761/commits/d913190a9f27679d85e424936785c0e2f3bcc8bf
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds `go` attribute and argument for the
lib.systems.elaborate function, and therefore to the
localSystem/crossSystem arguments of Nixpkgs.

This is similar to `rustc` attribute and allows fine-tuning Go builds,
though this would be implemented in subsequent commits. For example:

  import <nixpkgs> {
    crossSystem = (import <nixpkgs/lib>).systems.examples.gnu32 // {
      go.GO386 = "softfloat";
    };
  }
---
 lib/systems/default.nix   | 3 ++-
 lib/systems/platforms.nix | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 94dd52534aa0..24066b9b844b 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -160,8 +160,9 @@ rec {
           linux-kernel = args.linux-kernel or {};
           gcc = args.gcc or {};
           rustc = args.rustc or {};
+          go = args.go or {};
         } // platforms.select final)
-        linux-kernel gcc rustc;
+        linux-kernel gcc rustc go;
 
       linuxArch =
         if final.isAarch32 then "arm"
diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index d2e8f77bec03..1a00371859b0 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -3,7 +3,7 @@
 # targetPlatform, etc) containing at least the minimal set of attrs
 # required (see types.parsedPlatform in lib/systems/parse.nix).  This
 # file takes an already-valid platform and further elaborates it with
-# optional fields; currently these are: linux-kernel, gcc, and rustc.
+# optional fields; currently these are: linux-kernel, gcc, rustc, go.
 
 { lib }:
 rec {
