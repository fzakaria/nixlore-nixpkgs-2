From: "Danilo Cianfrone" <danilocianfr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aspect-cli: init at 5.5.4
Date: Sat, 26 Aug 2023 08:58:29 +0000
Message-ID: <251557.patch.bc6cfc54e69e@nixpkgs.nixlore.dev>
In-Reply-To: <251557@nixpkgs.nixlore.dev>
References: <251557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251557/commits/bc6cfc54e69ef313e162c6b808e7d19e18bb3382
X-GitHub-Login: iitsdani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/aspect-cli/default.nix | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/tools/aspect-cli/default.nix

diff --git a/pkgs/development/tools/aspect-cli/default.nix b/pkgs/development/tools/aspect-cli/default.nix
new file mode 100644
index 0000000000000..23b14f808a90b
--- /dev/null
+++ b/pkgs/development/tools/aspect-cli/default.nix
@@ -0,0 +1,56 @@
+{ stdenv, lib, fetchurl }:
+let
+  platform = {
+    x86_64-linux = "linux_amd64";
+    aarch64-linux = "linux_arm64";
+    x86_64-darwin = "darwin_amd64";
+    aarch64-darwin = "darwin_arm64";
+  }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
+
+  hash = {
+    x86_64-linux = "sha256-ZCmy+4jyEzrto8R9kE7tNDoy9Pq/lVjkR6dZHMyK5AE=";
+    aarch64-linux = "sha256-qEl9ch4qNNtNniyZM56dr7jtxUD8ZqKq1mxbkl7ISfw=";
+    x86_64-darwin = "sha256-vsBOYhvXmEg7tOIxkDigLOu9G2jUjqg9rB4B/L7bd64=";
+    aarch64-darwin = "sha256-YI2kOHkQ1FF/Y8EWF/H8dPwnrSkjwqWfOtDrd3gdVtY=";
+  }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation rec {
+  pname = "aspect-cli";
+  version = "5.5.4";
+
+  src = fetchurl {
+    inherit hash;
+    url = "https://github.com/aspect-build/aspect-cli/releases/download/${version}/aspect-${platform}";
+  };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp $src $out/bin/aspect
+    chmod +x $out/bin/aspect
+
+    # Symlinking `bazel` to `aspect` so both things are available in the PATH.
+    ln -s $out/bin/aspect $out/bin/bazel
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Drop-in replacement for the bazel CLI that comes with Bazel";
+    homepage = "https://github.com/aspect-build/aspect-cli";
+    changelog = "https://github.com/aspect-build/aspect-cli/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ar3s3ru ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9df193759d47b..7f3c56d314081 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18686,6 +18686,8 @@ with pkgs;
 
   buildBazelPackage = darwin.apple_sdk_11_0.callPackage ../build-support/build-bazel-package { };
 
+  aspect-cli = callPackage ../development/tools/aspect-cli { };
+
   bear = callPackage ../development/tools/build-managers/bear { };
 
   bingrep = callPackage ../development/tools/analysis/bingrep { };
