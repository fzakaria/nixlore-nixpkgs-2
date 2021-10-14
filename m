From: "John Shaffer" <jshaffer2112@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] carve: init at 0.0.2.
Date: Thu, 14 Oct 2021 00:22:30 +0000
Message-ID: <141588.patch.9490646d4196@nixpkgs.nixlore.dev>
In-Reply-To: <141588@nixpkgs.nixlore.dev>
References: <141588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141588/commits/9490646d419633941a41d1a0ce2fb3a25c8d9eeb
X-GitHub-Login: john-shaffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adapted from https://raw.githubusercontent.com/NixOS/nixpkgs/a91ebff9812de6604193b492656680cca005fbe7/pkgs/development/tools/clj-kondo/default.nix
with some changes:

* Add a step to build the jar because only source and binaries are provided.
* Use nativeBuildInputs instead of buildInputs.
---
 maintainers/maintainer-list.nix          |  6 +++
 pkgs/development/tools/carve/default.nix | 51 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 3 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/tools/carve/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8174b36839d4..ce5ce8f9af7b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5431,6 +5431,12 @@
     githubId = 297653;
     name = "Joe Salisbury";
   };
+  john-shaffer = {
+    email = "jshaffer2112@protonmail.com";
+    github = "john-shaffer";
+    githubId = 53870456;
+    name = "John Shaffer";
+  };
   johanot = {
     email = "write@ownrisk.dk";
     github = "johanot";
diff --git a/pkgs/development/tools/carve/default.nix b/pkgs/development/tools/carve/default.nix
new file mode 100644
index 000000000000..b569dd70a4bd
--- /dev/null
+++ b/pkgs/development/tools/carve/default.nix
@@ -0,0 +1,51 @@
+{ clojure, fetchFromGitHub, lib, graalvm11-ce, stdenv }:
+
+stdenv.mkDerivation rec {
+  pname = "carve";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "borkdude";
+    repo = "${pname}";
+    rev = "v${version}";
+    sha256 = "1yijjxhkl4hln4f2q2z20bpwmqn5brsi8l0iw8968nmh9s9qy1vq";
+  };
+
+  nativeBuildInputs = [ clojure graalvm11-ce ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Cannot create directory /homeless-shelter/.... Error: FILE_ERROR_ACCESS_DENIED
+    export HOME=$TMPDIR
+
+    # https://github.com/borkdude/carve/blob/a3a5b941d4327127e36541bf7322b15b33260386/script/compile#L10-L25
+    clojure -Sdeps "$(cat $src/deps.edn)" -J-Dclojure.compiler.direct-linking=true -X:native:uberjar
+    args=("-cp" "carve.jar"
+          "-H:Name=${pname}"
+          "-H:+ReportExceptionStackTraces"
+          "--initialize-at-build-time"
+          "-H:EnableURLProtocols=jar"
+          "--report-unsupported-elements-at-runtime"
+          "--verbose"
+          "--no-fallback"
+          "--no-server"
+          "-J-Xmx3g"
+          "carve.main")
+     native-image ''${args[@]}
+     runHook postBuild
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp carve $out/bin/carve
+  '';
+
+  meta = with lib; {
+    description = "Searches through Clojure code for unused vars and removes them";
+    homepage = "https://github.com/borkdude/carve";
+    license = licenses.epl10;
+    platforms = graalvm11-ce.meta.platforms;
+    maintainers = with maintainers; [ john-shaffer ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3197712d39a..81ef0f2c89a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -222,6 +222,8 @@ with pkgs;
 
   buildMaven = callPackage ../build-support/build-maven.nix {};
 
+  carve = callPackage ../development/tools/carve { };
+
   castget = callPackage ../applications/networking/feedreaders/castget { };
 
   castxml = callPackage ../development/tools/castxml {
