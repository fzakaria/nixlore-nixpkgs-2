From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_flatpak:_1.10.2_=E2=86=92_1.12.2?=
Date: Sun, 17 Oct 2021 17:47:41 +0000
Message-ID: <141913.c945166288@nixpkgs.nixlore.dev>
In-Reply-To: <141913@nixpkgs.nixlore.dev>
References: <141913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141913#issuecomment-945166288
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that is why I prefer to run each test manually. You could even try to parallelize it:

```patch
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
--- a/nixos/tests/installed-tests/flatpak.nix
+++ b/nixos/tests/installed-tests/flatpak.nix
@@ -1,6 +1,59 @@
 { pkgs, makeInstalledTest, ... }:
 
+let
+tests = [
+  "flatpak/test-auth.sh.test"
+  "flatpak/test-basic.sh.test"
+  "flatpak/test-build-update-repo.sh.test"
+  "flatpak/test-bundle@system-norevokefs.wrap.test"
+  "flatpak/test-bundle@system.wrap.test"
+  "flatpak/test-bundle@user.wrap.test"
+  "flatpak/test-completion.sh.test"
+  "flatpak/test-config.sh.test"
+  "flatpak/test-context.test"
+  "flatpak/test-default-remotes.sh.test"
+  "flatpak/test-exports.test"
+  "flatpak/test-extensions.sh.test"
+  "flatpak/test-http-utils.sh.test"
+  "flatpak/test-info@system.wrap.test"
+  "flatpak/test-info@user.wrap.test"
+  "flatpak/test-instance.test"
+  "flatpak/test-oci-registry@system.wrap.test"
+  "flatpak/test-oci-registry@user.wrap.test"
+  "flatpak/test-oci.sh.test"
+  "flatpak/test-override.sh.test"
+  "flatpak/test-portal.test"
+  "flatpak/test-prune.sh.test"
+  "flatpak/test-repo@system,oldsummary.wrap.test"
+  "flatpak/test-repo@system-norevokefs.wrap.test"
+  "flatpak/test-repo@system.wrap.test"
+  "flatpak/test-repo@user,oldsummary.wrap.test"
+  "flatpak/test-repo@user.wrap.test"
+  "flatpak/test-run@system,deltas.wrap.test"
+  "flatpak/test-run@system,nodeltas.wrap.test"
+  "flatpak/test-run@system-norevokefs,deltas.wrap.test"
+  "flatpak/test-run@system-norevokefs,nodeltas.wrap.test"
+  "flatpak/test-run@user,deltas.wrap.test"
+  "flatpak/test-run@user,nodeltas.wrap.test"
+  "flatpak/test-sideload@system.wrap.test"
+  "flatpak/test-sideload@user.wrap.test"
+  "flatpak/test-subset@system.wrap.test"
+  "flatpak/test-subset@user.wrap.test"
+  "flatpak/test-summaries@system.wrap.test"
+  "flatpak/test-summaries@user.wrap.test"
+  "flatpak/test-unused.sh.test"
+  "flatpak/test-update-portal@system.wrap.test"
+  "flatpak/test-update-portal@user.wrap.test"
+  "flatpak/test-update-remote-configuration@newsummary.wrap.test"
+  "flatpak/test-update-remote-configuration@oldsummary.wrap.test"
+  "flatpak/testcommon.test"
+  "flatpak/testlibrary.test"
+];
+in
+map
+(test:
 makeInstalledTest {
+  name = "${builtins.replaceStrings ["flatpak/" ".test" "@" ","] ["" "" "_" "_"] test}";
   tested = pkgs.flatpak;
   withX11 = true;
 
@@ -12,5 +65,6 @@ makeInstalledTest {
     virtualisation.diskSize = 3072;
   };
 
-  testRunnerFlags = "--timeout 3600";
-}
+  testRunnerFlags = "--timeout 3600 ${test}";
+})
+tests
```

Do not forget `--keep-going` flag for `nix-build`. With unstable Nix, you might get faster evals (`nix build -f nixos/tests/installed-tests flatpak -L --keep-going`). You can get clean logs later using `nix log`.
