From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/version: Warn about using the default of system.stateVersion
Date: Mon, 24 May 2021 16:02:16 +0000
Message-ID: <124261.c847148251@nixpkgs.nixlore.dev>
In-Reply-To: <124261@nixpkgs.nixlore.dev>
References: <124261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124261#issuecomment-847148251
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, you should probably add it to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/testing/test-instrumentation.nix:


```patch
diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index be5fa88b8ad..774738d0be1 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -129,6 +129,9 @@ with import ../../lib/qemu-flags.nix { inherit pkgs; };
     # Make sure we use the Guest Agent from the QEMU package for testing
     # to reduce the closure size required for the tests.
     services.qemuGuest.package = pkgs.qemu_test.ga;
+
+    # Squelch warning about unset system.stateVersion
+    system.stateVersion = lib.trivial.release;
   };
 
 }
```
