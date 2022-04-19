From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piv-agent: init at 0.18.0
Date: Tue, 19 Apr 2022 15:08:39 +0000
Message-ID: <169340.patch.887cff066f56@nixpkgs.nixlore.dev>
In-Reply-To: <169340@nixpkgs.nixlore.dev>
References: <169340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169340/commits/887cff066f56725c736922f4445c8f19a97b3067
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/piv-agent/default.nix | 56 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  4 ++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/tools/security/piv-agent/default.nix

diff --git a/pkgs/tools/security/piv-agent/default.nix b/pkgs/tools/security/piv-agent/default.nix
new file mode 100644
index 000000000000..574033fd94dd
--- /dev/null
+++ b/pkgs/tools/security/piv-agent/default.nix
@@ -0,0 +1,56 @@
+{ lib, buildGoModule, fetchFromGitHub, pkg-config, pcsclite }:
+
+buildGoModule rec {
+  pname = "piv-agent";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "smlx";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-FbA2mRNnIluUXONn3q2OUbjyh3+X50eyOglDTR39kFE=";
+    # populate values that require us to use git. By doing this in postFetch we
+    # can delete .git afterwards and maintain better reproducibility of the src.
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse --short HEAD > $out/SHORT_COMMIT
+      # 0000-00-00T00:00:00Z
+      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+  vendorSha256 = "sha256-LQIQ7OZJXIVWPoxfLzMV0pJtg/UzUNOLz8kd0c6o5RY=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ pcsclite ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  # ldflags based on metadata from git and go
+  preBuild = ''
+    ldflags+=" -X main.shortCommit=$(cat SHORT_COMMIT)"
+    ldflags+=" -X \"main.goVersion=$(go version)\""
+    ldflags+=" -X main.date=$(cat SOURCE_DATE_EPOCH)"
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/piv-agent --help
+    $out/bin/piv-agent version | grep "${version}"
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    homepage = "https://smlx.github.io/piv-agent/";
+    changelog = "https://github.com/smlx/piv-agent/releases";
+    description = "SSH and GPG agent you can use with your PIV hardware security device (e.g. a Yubikey)";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf0e839a16c8..3dd649a83a8b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -371,6 +371,10 @@ with pkgs;
 
   buildcatrust = with python3.pkgs; toPythonApplication buildcatrust;
 
+  piv-agent = callPackage ../tools/security/piv-agent {
+    buildGoModule = buildGo118Module;
+  };
+
   probe-rs-cli = callPackage ../development/tools/rust/probe-rs-cli {
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
