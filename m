From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra_unstable: 2022-06-16 -> 2022-06-30
Date: Sat, 02 Jul 2022 07:39:35 +0000
Message-ID: <179722.c1172854455@nixpkgs.nixlore.dev>
In-Reply-To: <179722@nixpkgs.nixlore.dev>
References: <179722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179722#issuecomment-1172854455
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Behold:

```patch
diff --git a/pkgs/development/tools/misc/hydra/unstable.nix b/pkgs/development/tools/misc/hydra/unstable.nix
index 709af8f4485..5f280da546c 100644
--- a/pkgs/development/tools/misc/hydra/unstable.nix
+++ b/pkgs/development/tools/misc/hydra/unstable.nix
@@ -211,6 +211,19 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  postPatch = ''
+      # Change 5s timeout for init to 30s
+        substituteInPlace t/lib/HydraTestContext.pm \
+          --replace 'expectOkay(5, ("hydra-init"));' 'expectOkay(30, ("hydra-init"));'
+
+        for file in t/**; do
+          echo fixing up $file
+          substituteInPlace $file \
+            --replace 'use warnings;' 'use warnings; \
+# HARNESS-TIMEOUT-EVENT 240'
+        done
+  '';
+
   preCheck = ''
     patchShebangs .
     export LOGNAME=''${LOGNAME:-foo}
```

The yath / Test2 harness thingey should accept this to change the default timeout from 60 seconds to 240 seconds. The hydra-init was also timing out for me when I was hacking on this while my PC was overloaded.
