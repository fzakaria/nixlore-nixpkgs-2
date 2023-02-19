From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/31] salve-mundi: init
Date: Sun, 19 Feb 2023 23:31:12 +0000
Message-ID: <217243.patch.36582b07ad0d@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/36582b07ad0dc038edf325cc60357245ca5e5100
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A very fancy wrapped GNU hello, showcasing various Nixpkgs features.
---
 pkgs/applications/misc/hello/salve-mundi.nix | 93 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/applications/misc/hello/salve-mundi.nix

diff --git a/pkgs/applications/misc/hello/salve-mundi.nix b/pkgs/applications/misc/hello/salve-mundi.nix
new file mode 100644
index 000000000000..d88994cde345
--- /dev/null
+++ b/pkgs/applications/misc/hello/salve-mundi.nix
@@ -0,0 +1,93 @@
+{ callPackage
+, lib
+, stdenv
+, fetchurl
+, nixos
+, testers
+, salve-mundi
+, makeWrapper
+, runCommand
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "salve-mundi";
+  version = "2.12.1";
+
+  src = fetchurl {
+    url = "mirror://gnu/hello/hello-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-jZkUKv2SV28wsM18tCqNxoCZmLxdYH2Idh9RLibH2yA=";
+  };
+
+  doCheck = true;
+
+
+  /* Wrap the program */
+
+  postInstall = lib.optionalString (finalAttrs.passthru.greeting != null) ''
+    wrapProgram $out/bin/hello --append-flags --greeting=${lib.escapeShellArg (lib.escapeShellArg finalAttrs.passthru.greeting)}
+  '';
+  nativeBuildInputs = [ makeWrapper ];
+  passthru.greeting = "SALVE MUNDI";
+
+
+  /* Tidy up the package attributes and make them useful */
+
+  __cleanAttrs = true;
+  passthru.exe = lib.getExe finalAttrs.finalPackage;
+  # We allow `hello.src` to be used in tests and examples, despite __cleanAttrs
+  passthru.src = finalAttrs.src;
+
+
+  /* Strict deps enforce a separation of concerns that also benefits cross compilation
+     and, for shells, shell completions support via nativeBuildInputs */
+
+  strictDeps = true;
+
+
+  /* A fairly extensive suite of extra tests that we like to hold either for
+     the package in the Nixpkgs package set, or even for all possible overrides
+     of the package. */
+
+  passthru.tests = {
+    version = testers.testVersion { package = salve-mundi; };
+
+    # We use Nixpkgs attributes instead of `finalAttrs.finalPackage` here
+    # because overriding is not supported. Running the test on an overridden
+    # finalPackage wouldn't work, and is a bit unnecessary anyway.
+    invariant-under-noXlibs =
+      testers.testEqualDerivation
+        "hello must not be rebuilt when environment.noXlibs is set."
+        salve-mundi
+        (nixos { environment.noXlibs = true; }).pkgs.salve-mundi;
+
+    run = runCommand "salve-mundi-test-run" {
+      nativeBuildInputs = [ finalAttrs.finalPackage ];
+    } ''
+      diff -U3 --color=auto <(hello) <(echo 'SALVE MUNDI')
+      touch $out
+    '';
+
+    restore-default-greeting = callPackage ./test.nix {
+      hello = finalAttrs.finalPackage.overrideAttrs (o: {
+        passthru = o.passthru // {
+          greeting = null;
+        };
+      });
+    };
+  };
+
+  meta = with lib; {
+    description = "A showcase of Nixpkgs features that produces an unfamiliar, archaic greeting";
+    longDescription = ''
+      GNU Hello is a program that prints "Hello, world!" when you run it.
+      It is fully customizable. This package proves it, and showcases some
+      of the fancier things you can do with Nixpkgs.
+    '';
+    mainProgram = "hello";
+    homepage = "https://www.gnu.org/software/hello/manual/";
+    changelog = "https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${finalAttrs.version}";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.roberth ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbcbb60bfcb3..5d2304dae4af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30431,6 +30431,8 @@ with pkgs;
 
   hello = callPackage ../applications/misc/hello { };
 
+  salve-mundi = callPackage ../applications/misc/hello/salve-mundi.nix { };
+
   hello-wayland = callPackage ../applications/graphics/hello-wayland { };
 
   hello-unfree = callPackage ../applications/misc/hello-unfree { };
