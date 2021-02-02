From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_flatpak:_1.8.2_=E2=86=92_1.10.1?=
Date: Tue, 02 Feb 2021 00:34:01 +0000
Message-ID: <111613.c771259343@nixpkgs.nixlore.dev>
In-Reply-To: <111613@nixpkgs.nixlore.dev>
References: <111613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111613#issuecomment-771259343
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`flatpak/test-summaries@system.wrap.test` seems to fail for me on this line: https://github.com/flatpak/flatpak/blob/1.10.1/tests/test-summaries.sh#L186

Quick repro
```diff
diff --git a/nixos/tests/installed-tests/default.nix b/nixos/tests/installed-tests/default.nix
index e5d7009bb7b..340b38bc695 100644
--- a/nixos/tests/installed-tests/default.nix
+++ b/nixos/tests/installed-tests/default.nix
@@ -67,7 +67,7 @@ let
             '' +
             ''
               machine.succeed(
-                  "gnome-desktop-testing-runner ${testRunnerFlags} -d '${tested.installedTests}/share'"
+                  "gnome-desktop-testing-runner ${testRunnerFlags} -d '${tested.installedTests}/share' 2>&1"
               )
             '';
         }
diff --git a/nixos/tests/installed-tests/flatpak.nix b/nixos/tests/installed-tests/flatpak.nix
index 8aeeaca90f6..1abcff0fefd 100644
--- a/nixos/tests/installed-tests/flatpak.nix
+++ b/nixos/tests/installed-tests/flatpak.nix
@@ -12,5 +12,5 @@ makeInstalledTest {
     virtualisation.diskSize = 3072;
   };
 
-  testRunnerFlags = "--timeout 3600";
+  testRunnerFlags = "--timeout 3600 flatpak/test-summaries@system.wrap.test";
 }
```
