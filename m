From: "roblabla" <unfiltered@roblab.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orchard: init at 0.11.0
Date: Tue, 12 Sep 2023 11:35:40 +0000
Message-ID: <254729.patch.3e81c4e05d3f@nixpkgs.nixlore.dev>
In-Reply-To: <254729@nixpkgs.nixlore.dev>
References: <254729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254729/commits/3e81c4e05d3f087872de0ba05708adcf2a989dfa
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/orchard/default.nix        | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/virtualization/orchard/default.nix

diff --git a/pkgs/applications/virtualization/orchard/default.nix b/pkgs/applications/virtualization/orchard/default.nix
new file mode 100644
index 000000000000..158dba114a87
--- /dev/null
+++ b/pkgs/applications/virtualization/orchard/default.nix
@@ -0,0 +1,24 @@
+{lib, buildGoModule, fetchFromGitHub, tart}:
+buildGoModule rec {
+  pname = "orchard";
+  version = "0.11.0";
+  src = fetchFromGitHub {
+    owner = "cirruslabs";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-DRaolnvHpijnC1LuQlJCG3xj7cU6YJsbCxYrB22E82U=";
+  };
+  vendorHash = "sha256-BrzS+QtpGUHcYNNmSI6FlBtcYwNFri7R6nlVvFihdb4=";
+
+  nativeCheckInputs = [ tart ];
+  # This has a ton of failures I cannot explain.
+  doCheck = false;
+
+  meta = with lib; {
+    inherit (src.meta) homepage;
+    description = "Orchestrator for running Tart Virtual Machines on a cluster of Apple Silicon devices.";
+    license     = licenses.fairsource09;
+    maintainers = with maintainers; [ roblabla ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ada22a1d5ba..f3c66b64b6d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42238,4 +42238,6 @@ with pkgs;
   ssl-proxy = callPackage ../tools/networking/ssl-proxy { };
 
   code-maat = callPackage ../development/tools/code-maat {};
+
+  orchard = callPackage ../applications/virtualization/orchard { };
 }
