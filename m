From: "booniepepper" <justin@so.dang.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dt: init at 1.2.3
Date: Mon, 07 Aug 2023 10:36:53 +0000
Message-ID: <247714.patch.192e29dcf8b9@nixpkgs.nixlore.dev>
In-Reply-To: <247714@nixpkgs.nixlore.dev>
References: <247714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247714/commits/192e29dcf8b970e7ae52b401102b1075c53d3f83
X-GitHub-Login: booniepepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: figsoda <figsoda@pm.me>
---
 pkgs/tools/text/dt/default.nix  | 43 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  6 +++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/tools/text/dt/default.nix

diff --git a/pkgs/tools/text/dt/default.nix b/pkgs/tools/text/dt/default.nix
new file mode 100644
index 000000000000..b0b269d0c430
--- /dev/null
+++ b/pkgs/tools/text/dt/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, testers
+, zigHook
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dt";
+  version = "1.2.3";
+
+  src = fetchFromGitHub {
+    owner = "so-dang-cool";
+    repo = "dt";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-C6sG8iqXs64x2AWCxKGFPyoXC1Fn4p2eSLWwJAQ8CSc=";
+  };
+
+  nativeBuildInputs = [ zigHook ];
+
+  passthru.tests.version = testers.testVersion { package = finalAttrs.dt; };
+
+  meta = {
+    homepage = "https://dt.plumbing";
+    description = "Duct tape for your unix pipes.";
+    longDescription = ''
+       dt is a utility and programming language. The utility is intended for
+       ergonomic in-the-shell execution. The language is straightforward (in
+       the most literal sense) with a minimal syntax that allows for
+       high-level, higher-order programming.
+
+       It's meant to supplement (not replace!) other tools like awk, sed,
+       xargs, and shell built-ins. Something like the Perl one-liners popular
+       yesteryear, but hopefully easier to read and reason through.
+
+       In short, dt is intended to be generally useful, with zero pretense of
+       elegance.
+    '';
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ booniepepper ];
+    mainProgram = "dt";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b09fdb2ceb96..6930b916ec8c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -595,6 +595,12 @@ with pkgs;
 
   dsq = callPackage ../tools/misc/dsq { };
 
+  dt = callPackage ../tools/text/dt {
+    zigHook = zigHook.override {
+      zig = buildPackages.zig_0_11;
+    };
+  };
+
   dtv-scan-tables = callPackage ../data/misc/dtv-scan-tables { };
 
   dufs = callPackage ../servers/http/dufs {
