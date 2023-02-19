From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zigmod: init at 90
Date: Sun, 19 Feb 2023 20:54:29 +0000
Message-ID: <217229.patch.3133ee940ec0@nixpkgs.nixlore.dev>
In-Reply-To: <217229@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229/commits/3133ee940ec08d5c93a95933b5c49812910d516e
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zigmod/buildZigmodPackage.nix | 105 ++++++++++++++++++
 pkgs/by-name/zi/zigmod/package.nix            |  97 ++++++++++++++++
 pkgs/by-name/zi/zigmod/tests/clap/.gitignore  |   4 +
 pkgs/by-name/zi/zigmod/tests/clap/build.zig   |  34 ++++++
 pkgs/by-name/zi/zigmod/tests/clap/default.nix |  24 ++++
 .../by-name/zi/zigmod/tests/clap/src/main.zig |  21 ++++
 pkgs/by-name/zi/zigmod/tests/clap/zigmod.lock |   2 +
 pkgs/by-name/zi/zigmod/tests/clap/zigmod.yml  |   6 +
 pkgs/by-name/zi/zigmod/tests/default.nix      |   5 +
 pkgs/top-level/all-packages.nix               |   5 +
 10 files changed, 303 insertions(+)
 create mode 100644 pkgs/by-name/zi/zigmod/buildZigmodPackage.nix
 create mode 100644 pkgs/by-name/zi/zigmod/package.nix
 create mode 100644 pkgs/by-name/zi/zigmod/tests/clap/.gitignore
 create mode 100644 pkgs/by-name/zi/zigmod/tests/clap/build.zig
 create mode 100644 pkgs/by-name/zi/zigmod/tests/clap/default.nix
 create mode 100644 pkgs/by-name/zi/zigmod/tests/clap/src/main.zig
 create mode 100644 pkgs/by-name/zi/zigmod/tests/clap/zigmod.lock
 create mode 100644 pkgs/by-name/zi/zigmod/tests/clap/zigmod.yml
 create mode 100644 pkgs/by-name/zi/zigmod/tests/default.nix

diff --git a/pkgs/by-name/zi/zigmod/buildZigmodPackage.nix b/pkgs/by-name/zi/zigmod/buildZigmodPackage.nix
new file mode 100644
index 000000000000..50f556876c0d
--- /dev/null
+++ b/pkgs/by-name/zi/zigmod/buildZigmodPackage.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+
+  cacert,
+  git,
+  zig,
+  zigmod,
+}:
+
+{
+  pname,
+  version,
+  src,
+  lockFile,
+  manifestFile,
+  depsOutputHash,
+  buildFlags ? "",
+  meta ? { },
+  nativeBuildInputs ? [ ],
+  postUnpack ? "",
+  preBuild ? "",
+  ...
+}@attrs:
+let
+  depsDir = ".zigmod";
+
+  deps = stdenv.mkDerivation {
+    name = "${pname}-deps.tar.gz";
+
+    inherit pname version;
+
+    srcs = [
+      lockFile
+      manifestFile
+    ];
+
+    sourceRoot = ".";
+
+    unpackPhase = ''
+      cp ${lockFile} $sourceRoot/zigmod.lock
+      cp ${manifestFile} $sourceRoot/zigmod.yml
+      chmod -R u+w $sourceRoot
+    '';
+
+    nativeBuildInputs = [
+      cacert
+      git
+      zigmod
+    ];
+
+    buildPhase = ''
+      zigmod fetch
+    '';
+
+    installPhase = ''
+      find ${depsDir} -name .git -type d -prune -exec rm -rf {} \;;
+      # Build a reproducible tar, per instructions at https://reproducible-builds.org/docs/archives/
+      tar --owner=0 --group=0 --numeric-owner --format=gnu \
+          --sort=name --mtime="@$SOURCE_DATE_EPOCH" \
+          -czf $out -C ${depsDir} .
+    '';
+
+    outputHash = depsOutputHash;
+    outputHashMode = "recursive";
+  };
+in
+stdenv.mkDerivation (
+  attrs
+  // {
+    inherit pname version src;
+
+    nativeBuildInputs = [
+      zig
+      zigmod
+    ] ++ nativeBuildInputs;
+
+    postUnpack =
+      ''
+        mkdir -p $sourceRoot/${depsDir}
+        tar -xf ${deps} -C $sourceRoot/${depsDir}
+      ''
+      + postUnpack;
+
+    buildPhase =
+      attrs.buildPhase or ''
+        runHook preBuild
+
+        zigmod fetch
+        zig build -Doptimize=ReleaseSafe -Dcpu=baseline ${buildFlags} --prefix $out
+
+        runHook postBuild
+      '';
+
+    preBuild =
+      ''
+        export XDG_CACHE_HOME="$(mktemp -d)"
+      ''
+      + preBuild;
+
+    meta = {
+      inherit (zig.meta) platforms;
+    } // meta;
+  }
+)
diff --git a/pkgs/by-name/zi/zigmod/package.nix b/pkgs/by-name/zi/zigmod/package.nix
new file mode 100644
index 000000000000..f854c82d1a38
--- /dev/null
+++ b/pkgs/by-name/zi/zigmod/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  callPackage,
+
+  cacert,
+  git,
+  zig,
+}:
+
+let
+  pname = "zigmod";
+  version = "90";
+
+  src = fetchFromGitHub {
+    owner = "nektro";
+    repo = "zigmod";
+    rev = "r${version}";
+    hash = "sha256-IFcIK+dLTzogsYX5Ekw1lL9vlnUeh6I11fq9zOoW4io=";
+  };
+
+  preBuild = ''
+    export XDG_CACHE_HOME="$(mktemp -d)"
+  '';
+
+  depsDir = "zig-cache/zigmod";
+
+  deps = stdenv.mkDerivation {
+    name = "${pname}-deps.tar.gz";
+
+    inherit
+      pname
+      preBuild
+      src
+      version
+      ;
+
+    nativeBuildInputs = [
+      cacert
+      git
+      zig
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      # Dependencies will be fetched prior to building this dummy program
+      echo "pub fn main() void {}" > src/main.zig
+      zig build
+    '';
+
+    installPhase = ''
+      find ${depsDir} -name .git -type d -prune -exec rm -rf {} \;;
+      # Build a reproducible tar, per instructions at https://reproducible-builds.org/docs/archives/
+      tar --owner=0 --group=0 --numeric-owner --format=gnu \
+          --sort=name --mtime="@$SOURCE_DATE_EPOCH" \
+          -czf $out -C ${depsDir} .
+    '';
+
+    outputHash = "sha256-pwlSdzxbGpnqR4eClq2jHLTeri8b5rzs2lErNsS77Hg=";
+  };
+in
+stdenv.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    preBuild
+    ;
+
+  nativeBuildInputs = [ zig ];
+
+  postUnpack = ''
+    mkdir -p $sourceRoot/${depsDir}
+    tar -xf ${deps} -C $sourceRoot/${depsDir}
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    zig build -Dmode=ReleaseSafe -Dcpu=baseline -Dtag=${version} --prefix $out
+
+    runHook postBuild
+  '';
+
+  passthru.tests = callPackage ./tests { };
+
+  meta = {
+    description = "A package manager for the Zig programming language";
+    homepage = "https://github.com/nektro/zigmod";
+    changelog = "https://github.com/nektro/zigmod/releases/tag/r${version}";
+    license = lib.licenses.mit;
+    inherit (zig.meta) platforms;
+    maintainers = with lib.maintainers; [ paveloom ];
+  };
+}
diff --git a/pkgs/by-name/zi/zigmod/tests/clap/.gitignore b/pkgs/by-name/zi/zigmod/tests/clap/.gitignore
new file mode 100644
index 000000000000..daadbd348952
--- /dev/null
+++ b/pkgs/by-name/zi/zigmod/tests/clap/.gitignore
@@ -0,0 +1,4 @@
+.zigmod
+deps.zig
+zig-cache
+zig-out
diff --git a/pkgs/by-name/zi/zigmod/tests/clap/build.zig b/pkgs/by-name/zi/zigmod/tests/clap/build.zig
new file mode 100644
index 000000000000..e7fb17a192dc
--- /dev/null
+++ b/pkgs/by-name/zi/zigmod/tests/clap/build.zig
@@ -0,0 +1,34 @@
+const std = @import("std");
+
+const deps = @import("deps.zig");
+
+pub fn build(b: *std.Build) void {
+    const target = b.standardTargetOptions(.{});
+
+    const optimize = b.standardOptimizeOption(.{});
+
+    const exe = b.addExecutable(.{
+        .name = "test",
+        // In this case the main source file is merely a path, however, in more
+        // complicated build scripts, this could be a generated file.
+        .root_source_file = .{ .path = "src/main.zig" },
+        .target = target,
+        .optimize = optimize,
+    });
+
+    b.installArtifact(exe);
+
+    deps.addAllTo(exe);
+
+    const run_cmd = b.addRunArtifact(exe);
+
+    run_cmd.step.dependOn(b.getInstallStep());
+
+    if (b.args) |args| {
+        run_cmd.addArgs(args);
+    }
+
+    const run_step = b.step("run", "Run the app");
+    run_step.dependOn(&run_cmd.step);
+}
+
diff --git a/pkgs/by-name/zi/zigmod/tests/clap/default.nix b/pkgs/by-name/zi/zigmod/tests/clap/default.nix
new file mode 100644
index 000000000000..f9ace6f17e1a
--- /dev/null
+++ b/pkgs/by-name/zi/zigmod/tests/clap/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildZigmodPackage,
+  zig_0_12,
+}:
+
+buildZigmodPackage.override { zig = zig_0_12; } {
+  pname = "zigmod-clap-test";
+  version = "1";
+
+  src = ./.;
+
+  lockFile = fetchurl {
+    url = "file:///" + ./zigmod.lock;
+    hash = "sha256-9phQeqUJ9JJmmGqE3vdGnHMFzylH8SkO1dNgTcH08VY=";
+  };
+  manifestFile = fetchurl {
+    url = "file:///" + ./zigmod.yml;
+    hash = "sha256-W6SBtM7JJdfCARx0p1VsGdqDeON/nnYhJLOGElwovk8=";
+  };
+
+  depsOutputHash = "sha256-/vwtkLpizO2itNluJlvNJE1nwfZoyEOIqPr0efO8Q+Q=";
+}
diff --git a/pkgs/by-name/zi/zigmod/tests/clap/src/main.zig b/pkgs/by-name/zi/zigmod/tests/clap/src/main.zig
new file mode 100644
index 000000000000..092c39bda82b
--- /dev/null
+++ b/pkgs/by-name/zi/zigmod/tests/clap/src/main.zig
@@ -0,0 +1,21 @@
+const std = @import("std");
+
+const clap = @import("clap");
+
+pub fn main() !void {
+    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
+    defer _ = gpa.deinit();
+
+    const params = comptime clap.parseParamsComptime(
+        \\-h, --help     Display this help and exit.
+        \\
+    );
+
+    var res = try clap.parse(clap.Help, &params, clap.parsers.default, .{
+        .allocator = gpa.allocator(),
+    });
+    defer res.deinit();
+
+    if (res.args.help != 0)
+        return clap.help(std.io.getStdErr().writer(), clap.Help, &params, .{});
+}
diff --git a/pkgs/by-name/zi/zigmod/tests/clap/zigmod.lock b/pkgs/by-name/zi/zigmod/tests/clap/zigmod.lock
new file mode 100644
index 000000000000..12ab3d024b83
--- /dev/null
+++ b/pkgs/by-name/zi/zigmod/tests/clap/zigmod.lock
@@ -0,0 +1,2 @@
+2
+git https://github.com/Hejsil/zig-clap commit-8c98e64
diff --git a/pkgs/by-name/zi/zigmod/tests/clap/zigmod.yml b/pkgs/by-name/zi/zigmod/tests/clap/zigmod.yml
new file mode 100644
index 000000000000..6dcea8801f50
--- /dev/null
+++ b/pkgs/by-name/zi/zigmod/tests/clap/zigmod.yml
@@ -0,0 +1,6 @@
+id: yncnugwm6pe1kfvgh71gkdcslsjot8eyvukp7ivm6fraumu9
+name: test
+license: MIT
+description:
+root_dependencies:
+  - src: git https://github.com/Hejsil/zig-clap commit-8c98e64
diff --git a/pkgs/by-name/zi/zigmod/tests/default.nix b/pkgs/by-name/zi/zigmod/tests/default.nix
new file mode 100644
index 000000000000..12ecc1d0aa33
--- /dev/null
+++ b/pkgs/by-name/zi/zigmod/tests/default.nix
@@ -0,0 +1,5 @@
+{ callPackage }:
+
+{
+  clap = callPackage ./clap { };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 367791db4db2..e35a771d2a50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19885,6 +19885,11 @@ with pkgs;
 
   ytt = callPackage ../development/tools/ytt { };
 
+  zigmod = callPackage ../by-name/zi/zigmod/package.nix {
+    zig = zig_0_12;
+  };
+  buildZigmodPackage = callPackage ../by-name/zi/zigmod/buildZigmodPackage.nix { };
+
   zydis = callPackage ../development/libraries/zydis { };
 
   grabserial = callPackage ../development/tools/grabserial { };
