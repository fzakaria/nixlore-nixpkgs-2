From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/79] nixos/all-tests: register tests
Date: Tue, 05 Oct 2021 19:46:36 +0000
Message-ID: <140669.patch.bcf486461fd3@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/bcf486461fd398422a87f1e51e5744f9fa90294b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add a `jobset.nix` to test this on my self-hosted Hydra (which btw
uses this feature already :p).
---
 jobset.nix                | 13 +++++++++++++
 nixos/tests/all-tests.nix |  3 +++
 2 files changed, 16 insertions(+)
 create mode 100644 jobset.nix

diff --git a/jobset.nix b/jobset.nix
new file mode 100644
index 000000000000..cd3fe9e4ddf2
--- /dev/null
+++ b/jobset.nix
@@ -0,0 +1,13 @@
+let
+  release = import ./nixos/release.nix {
+    supportedSystems = [ "x86_64-linux" ];
+  };
+in
+
+{
+  container-tests = {
+    general = release.tests.containers-next;
+    migration = release.tests.container-migration;
+    activation = release.tests.containers-config-activation;
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4f62980e8e91..e47eea857b02 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -72,6 +72,9 @@ in
   cockroachdb = handleTestOn ["x86_64-linux"] ./cockroachdb.nix {};
   collectd = handleTest ./collectd.nix {};
   consul = handleTest ./consul.nix {};
+  containers-next = handleTest ./containers-next.nix {};
+  container-migration = handleTest ./container-migration.nix {};
+  containers-config-activation = handleTest ./containers-config-activation.nix {};
   containers-bridge = handleTest ./containers-bridge.nix {};
   containers-custom-pkgs.nix = handleTest ./containers-custom-pkgs.nix {};
   containers-ephemeral = handleTest ./containers-ephemeral.nix {};
