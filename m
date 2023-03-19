From: =?utf-8?q?Batuhan_Apayd=C4=B1n?= <batuhan.apaydin@trendyol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbom-scorecard: init as 0.0.6
Date: Sun, 19 Mar 2023 14:43:24 +0000
Message-ID: <222026.patch.22a8d203d4c4@nixpkgs.nixlore.dev>
In-Reply-To: <222026@nixpkgs.nixlore.dev>
References: <222026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222026/commits/22a8d203d4c4b628d4e8e24c7cc4fff38b97f5a7
X-GitHub-Login: developer-guy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Batuhan Apaydın <batuhan.apaydin@trendyol.com>
---
 pkgs/tools/misc/sbom-scorecard/default.nix | 62 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/tools/misc/sbom-scorecard/default.nix

diff --git a/pkgs/tools/misc/sbom-scorecard/default.nix b/pkgs/tools/misc/sbom-scorecard/default.nix
new file mode 100644
index 000000000000..bcb60c92c181
--- /dev/null
+++ b/pkgs/tools/misc/sbom-scorecard/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+}:
+
+buildGoModule rec {
+  pname = "sbom-scorecard";
+  version = "0.0.6";
+
+  src = fetchFromGitHub {
+    owner = "eBay";
+    repo = "sbom-scorecard";
+    rev = "${version}";
+    hash = "sha256-XE+c1IhtC5dHdVTQbtSqQky2Drwgd5ADzH8DdtJhYfA=";
+    # populate values that require us to use git. By doing this in postFetch we
+    # can delete .git afterwards and maintain better reproducibility of the src.
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse HEAD > $out/COMMIT
+      # '0000-00-00T00:00:00Z'
+      date -u -d "@$(git log -1 --pretty=%ct)" "+'%Y-%m-%dT%H:%M:%SZ'" > $out/SOURCE_DATE_EPOCH
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+
+  vendorSha256 = "sha256-hHJJadD0q5obhdAQj24cFBsFujwWplRsshR4OXc8Dco=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  CGO_ENABLED = 0;
+  GO111MODULE = "on";
+  GOWORK = "off";
+  GOFLAGS = "-trimpath";
+
+  subPackages = [ "./cmd/sbom-scorecard" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-buildid="
+    "-X main.Version=v${version}"
+    "-X main.TreeState=clean"
+  ];
+
+  doCheck = false;
+
+ # ldflags based on metadata from git and source
+  preBuild = ''
+    ldflags+=" -X main.Commit=$(cat COMMIT)"
+    ldflags+=" -X main.CommitDate=$(cat SOURCE_DATE_EPOCH)"
+  '';
+
+  meta = {
+    homepage = "https://github.com/eBay/sbom-scorecard";
+    changelog = "https://github.com/eBay/sbom-scorecard/releases/tag/${version}";
+    description = "Generate a score for your sbom to understand if it will actually be useful.";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ developer-guy ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 961f59a1b9de..a9d063c20071 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26940,6 +26940,8 @@ with pkgs;
 
   sassc = callPackage ../development/tools/sassc { };
 
+  sbom-scorecard = callPackage ../tools/misc/sbom-scorecard { };
+
   scanmem = callPackage ../tools/misc/scanmem { };
 
   schedtool = callPackage ../os-specific/linux/schedtool { };
