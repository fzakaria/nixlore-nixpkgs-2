From: "Evan Mattiza" <nix@mattiza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] otel-cli: init at 0.0.19
Date: Thu, 28 Oct 2021 21:07:21 +0000
Message-ID: <143475.patch.32401ca026f3@nixpkgs.nixlore.dev>
In-Reply-To: <143475@nixpkgs.nixlore.dev>
References: <143475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143475/commits/32401ca026f3627a14b573d228f3535aae454695
X-GitHub-Login: emattiza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial package addition of otel-cli, a cli opentelemetry application to
support command-line application instrumentation and observability.
---
 maintainers/maintainer-list.nix      |  6 ++++++
 pkgs/tools/misc/otel-cli/default.nix | 29 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 3 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/misc/otel-cli/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4e3a5f97f432..38dbbad7ebed 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3360,6 +3360,12 @@
     githubId = 11006031;
     name = "Leo Maroni";
   };
+  emattiza = {
+    email = "nix@mattiza.dev";
+    github = "emattiza";
+    githubId = 11719476;
+    name = "Evan Mattiza";
+  };
   emmanuelrosa = {
     email = "emmanuel_rosa@aol.com";
     matrix = "@emmanuelrosa:matrix.org";
diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
new file mode 100644
index 000000000000..0949fe2b4b78
--- /dev/null
+++ b/pkgs/tools/misc/otel-cli/default.nix
@@ -0,0 +1,29 @@
+{ lib, buildGoModule, fetchFromGitHub, getent }:
+
+buildGoModule rec {
+  inherit getent;
+  pname = "otel-cli";
+  version = "0.0.19";
+  src = fetchFromGitHub {
+    owner = "equinix-labs";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-jQKoj55ty68yMDOa7/ulH1xZdI1GUoFyiPWdBHRWDNM=";
+  };
+  checkInputs = [ getent ];
+  vendorSha256 = "sha256-IJ2Gq5z1oNvcpWPh+BMs46VZMN1lHyE+M7kUinTSRr8=";
+  preCheck = ''
+    # This is necessary due to path hard-coding in the E2E Acceptance Test
+    ln -s ${getent}/bin/getent /bin/getent
+    # Must build full binary cli app for test run
+    go build .
+  '';
+  doCheck = false;
+  meta = with lib; {
+    homepage = "https://github.com/equinix-labs/otel-cli";
+    description = "a cli tool for otel instrumenting command line work";
+    platforms = ["x86_64-linux" "i686-linux" "aarch64-linux"];
+    license = with licenses; [asl20];
+    maintainers = with lib.maintainers; [ emattiza ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e306a5faa0b5..1a40423cf15b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8249,6 +8249,8 @@ with pkgs;
 
   ostree = callPackage ../tools/misc/ostree { };
 
+  otel-cli = callPackage ../tools/misc/otel-cli {};
+
   otfcc = callPackage ../tools/misc/otfcc { };
 
   otpclient = callPackage ../applications/misc/otpclient { };
