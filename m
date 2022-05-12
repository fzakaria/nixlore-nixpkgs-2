From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/64] treewide: fix additional misspellings
Date: Thu, 12 May 2022 06:18:09 +0000
Message-ID: <172663.patch.ed4275c8cfb8@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/ed4275c8cfb814f16d45eca40e62693b8e6b9286
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/testers.chapter.md                             | 2 +-
 doc/languages-frameworks/python.section.md                  | 6 +++---
 doc/old/cross.txt                                           | 2 +-
 lib/systems/default.nix                                     | 2 +-
 nixos/doc/manual/from_md/release-notes/rl-2003.section.xml  | 2 +-
 nixos/doc/manual/release-notes/rl-2003.section.md           | 2 +-
 .../services/network-filesystems/orangefs/client.nix        | 2 +-
 .../networking/remote/citrix-workspace/generic.nix          | 2 +-
 pkgs/applications/terminal-emulators/foot/default.nix       | 2 +-
 pkgs/os-specific/linux/displaylink/default.nix              | 2 +-
 pkgs/tools/wayland/wev/default.nix                          | 2 +-
 11 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/doc/builders/testers.chapter.md b/doc/builders/testers.chapter.md
index c6fb71de0180..e81a19f6825e 100644
--- a/doc/builders/testers.chapter.md
+++ b/doc/builders/testers.chapter.md
@@ -55,7 +55,7 @@ Use the derivation hash to invalidate the output via name, for testing.
 Type: `(a@{ name, ... } -> Derivation) -> a -> Derivation`
 
 Normally, fixed output derivations can and should be cached by their output
-hash only, but for testing we want to re-fetch everytime the fetcher changes.
+hash only, but for testing we want to re-fetch every time the fetcher changes.
 
 Changes to the fetcher become apparent in the drvPath, which is a hash of
 how to fetch, rather than a fixed store path.
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index fe28f94c069d..4357d25574cc 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -602,7 +602,7 @@ been removed, in this case, it's recommended to use `pytestCheckHook`.
 `test` command for a checkPhase which runs `pytest`. This is also beneficial
 when a package may need many items disabled to run the test suite.
 
-Using the example above, the analagous pytestCheckHook usage would be:
+Using the example above, the analogous pytestCheckHook usage would be:
 
 ```
   checkInputs = [ pytestCheckHook ];
@@ -621,7 +621,7 @@ Using the example above, the analagous pytestCheckHook usage would be:
   ];
 ```
 
-This is expecially useful when tests need to be conditionallydisabled,
+This is especially useful when tests need to be conditionallydisabled,
 for example:
 
 ```
@@ -643,7 +643,7 @@ are disabled.
 
 #### Using pythonImportsCheck {#using-pythonimportscheck}
 
-Although unit tests are highly prefered to validate correctness of a package, not
+Although unit tests are highly preferred to validate correctness of a package, not
 all packages have test suites that can be ran easily, and some have none at all.
 To help ensure the package still works, `pythonImportsCheck` can attempt to import
 the listed modules.
diff --git a/doc/old/cross.txt b/doc/old/cross.txt
index 064ca8d37b01..fa096e81a08c 100644
--- a/doc/old/cross.txt
+++ b/doc/old/cross.txt
@@ -303,7 +303,7 @@ One of the compiler flags that GCC uses for this compiler is called X_CFLAGS.
 This is used by the Nix build process to set the dynamic linker, glibc
 in the case of i686-linux using the default Nix packages collection.
 
-Obiously, since we need to compile libstc++ for arm-linux with uClibc linking
+Obviously, since we need to compile libstc++ for arm-linux with uClibc linking
 will not be done correctly: you can't link object files built for arm-linux
 with a glibc built for i686-linux.
 
diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 4ff6f8ae1240..909dc0e569ec 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -14,7 +14,7 @@ rec {
   # necessary.
   #
   # `parsed` is inferred from args, both because there are two options with one
-  # clearly prefered, and to prevent cycles. A simpler fixed point where the RHS
+  # clearly preferred, and to prevent cycles. A simpler fixed point where the RHS
   # always just used `final.*` would fail on both counts.
   elaborate = args': let
     args = if lib.isString args' then { system = args'; }
diff --git a/nixos/doc/manual/from_md/release-notes/rl-2003.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2003.section.xml
index 53e6e1329a94..c4377da3e329 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2003.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2003.section.xml
@@ -165,7 +165,7 @@
           should give users of the NixOS integration framework a
           transitory period to rewrite their tests to use the Python
           implementation. Users of the Perl driver will see this warning
-          everytime they use it:
+          every time they use it:
         </para>
         <programlisting>
 $ warning: Perl VM tests are deprecated and will be removed for 20.09.
diff --git a/nixos/doc/manual/release-notes/rl-2003.section.md b/nixos/doc/manual/release-notes/rl-2003.section.md
index b92c7f6634c7..d0f10f2b9aa1 100644
--- a/nixos/doc/manual/release-notes/rl-2003.section.md
+++ b/nixos/doc/manual/release-notes/rl-2003.section.md
@@ -61,7 +61,7 @@ In addition to numerous new and upgraded packages, this release has the followin
   }
   ```
 
-- The testing driver implementation in NixOS is now in Python `make-test-python.nix`. This was done by Jacek Galowicz ([\@tfc](https://github.com/tfc)), and with the collaboration of Julian Stecklina ([\@blitz](https://github.com/blitz)) and Jana Traue ([\@jtraue](https://github.com/jtraue)). All documentation has been updated to use this testing driver, and a vast majority of the 286 tests in NixOS were ported to python driver. In 20.09 the Perl driver implementation, `make-test.nix`, is slated for removal. This should give users of the NixOS integration framework a transitory period to rewrite their tests to use the Python implementation. Users of the Perl driver will see this warning everytime they use it:
+- The testing driver implementation in NixOS is now in Python `make-test-python.nix`. This was done by Jacek Galowicz ([\@tfc](https://github.com/tfc)), and with the collaboration of Julian Stecklina ([\@blitz](https://github.com/blitz)) and Jana Traue ([\@jtraue](https://github.com/jtraue)). All documentation has been updated to use this testing driver, and a vast majority of the 286 tests in NixOS were ported to python driver. In 20.09 the Perl driver implementation, `make-test.nix`, is slated for removal. This should give users of the NixOS integration framework a transitory period to rewrite their tests to use the Python implementation. Users of the Perl driver will see this warning every time they use it:
 
   ```ShellSession
   $ warning: Perl VM tests are deprecated and will be removed for 20.09.
diff --git a/nixos/modules/services/network-filesystems/orangefs/client.nix b/nixos/modules/services/network-filesystems/orangefs/client.nix
index 36ea5af2168d..98ee2d5b79be 100644
--- a/nixos/modules/services/network-filesystems/orangefs/client.nix
+++ b/nixos/modules/services/network-filesystems/orangefs/client.nix
@@ -21,7 +21,7 @@ in {
       fileSystems = mkOption {
         description = ''
           The orangefs file systems to be mounted.
-          This option is prefered over using <option>fileSystems</option> directly since
+          This option is preferred over using <option>fileSystems</option> directly since
           the pvfs client service needs to be running for it to be mounted.
         '';
 
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index bfd9e402f956..d6488c3f460b 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -189,7 +189,7 @@ stdenv.mkDerivation rec {
     echo "Copy .desktop files."
     cp $out/opt/citrix-icaclient/desktop/* $out/share/applications/
 
-    # We introduce a dependency on the source file so that it need not be redownloaded everytime
+    # We introduce a dependency on the source file so that it need not be redownloaded every time
     echo $src >> "$out/share/workspace_dependencies.pin"
 
     runHook postInstall
diff --git a/pkgs/applications/terminal-emulators/foot/default.nix b/pkgs/applications/terminal-emulators/foot/default.nix
index abcea5f69a06..a815f784d6e9 100644
--- a/pkgs/applications/terminal-emulators/foot/default.nix
+++ b/pkgs/applications/terminal-emulators/foot/default.nix
@@ -193,7 +193,7 @@ stdenv.mkDerivation rec {
       allowPgo = false;
     };
 
-    # By changing name, this will get rebuilt everytime we change version,
+    # By changing name, this will get rebuilt every time we change version,
     # even if the hash stays the same. Consequently it'll fail if we introduce
     # a hash mismatch when updating.
     stimulus-script-is-current = stimulusGenerator.src.overrideAttrs (_: {
diff --git a/pkgs/os-specific/linux/displaylink/default.nix b/pkgs/os-specific/linux/displaylink/default.nix
index 1823613a58a4..032bb5493fb1 100644
--- a/pkgs/os-specific/linux/displaylink/default.nix
+++ b/pkgs/os-specific/linux/displaylink/default.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     wrapProgram $out/bin/DisplayLinkManager \
       --chdir "$out/lib/displaylink"
 
-    # We introduce a dependency on the source file so that it need not be redownloaded everytime
+    # We introduce a dependency on the source file so that it need not be redownloaded every time
     echo $src >> "$out/share/workspace_dependencies.pin"
   '';
 
diff --git a/pkgs/tools/wayland/wev/default.nix b/pkgs/tools/wayland/wev/default.nix
index d04cee342b7e..3a838e550706 100644
--- a/pkgs/tools/wayland/wev/default.nix
+++ b/pkgs/tools/wayland/wev/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     homepage = "https://git.sr.ht/~sircmpwn/wev";
     description = "Wayland event viewer";
     longDescription = ''
-      This is a tool for debugging events on a Wayland window, analagous to the
+      This is a tool for debugging events on a Wayland window, analogous to the
       X11 tool xev.
     '';
     license = licenses.mit;
