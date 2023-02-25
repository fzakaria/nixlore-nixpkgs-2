From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] matrix-synapse-tools.matrix-synapse-diskspace-janitor: init at unstable-2023-01-16
Date: Sat, 25 Feb 2023 02:59:46 +0000
Message-ID: <218145.patch.d1bdfb24e56a@nixpkgs.nixlore.dev>
In-Reply-To: <218145@nixpkgs.nixlore.dev>
References: <218145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218145/commits/d1bdfb24e56aabc2eb8d945d22e594b75dba0e03
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-synapse/tools/default.nix |  2 ++
 .../matrix-synapse-diskspace-janitor.nix      | 27 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/servers/matrix-synapse/tools/matrix-synapse-diskspace-janitor.nix

diff --git a/pkgs/servers/matrix-synapse/tools/default.nix b/pkgs/servers/matrix-synapse/tools/default.nix
index defc35bc0e0a..173005eaed1a 100644
--- a/pkgs/servers/matrix-synapse/tools/default.nix
+++ b/pkgs/servers/matrix-synapse/tools/default.nix
@@ -2,5 +2,7 @@
 {
   rust-synapse-compress-state = callPackage ./rust-synapse-compress-state.nix { };
 
+  matrix-synapse-diskspace-janitor = callPackage ./matrix-synapse-diskspace-janitor.nix { };
+
   synadm = callPackage ./synadm.nix { };
 }
diff --git a/pkgs/servers/matrix-synapse/tools/matrix-synapse-diskspace-janitor.nix b/pkgs/servers/matrix-synapse/tools/matrix-synapse-diskspace-janitor.nix
new file mode 100644
index 000000000000..d212159cb8cf
--- /dev/null
+++ b/pkgs/servers/matrix-synapse/tools/matrix-synapse-diskspace-janitor.nix
@@ -0,0 +1,27 @@
+{ lib, buildGoModule, fetchFromGitea }:
+
+buildGoModule rec {
+  pname = "matrix-synapse-diskspace-janitor";
+  version = "unstable-2023-01-16";
+
+  src = fetchFromGitea {
+    domain = "git.cyberia.club";
+    owner = "cyberia";
+    repo = "matrix-synapse-diskspace-janitor";
+    rev = "7c9297931104d31c4fc9740d32dfce7b8262a189";
+    sha256 = "sha256-rsSJsvBbz8yJ+AcSInUxGN660WUrHicslwv4NU+1M9I=";
+  };
+
+  vendorHash = "sha256-oxEzqqKU/pCbt9i6M4nirCjo6T9UZTiknoo9CigbO1I=";
+
+  # Note there is a systemd service included in the upstream repository, but it
+  # assumes too many things about the system environment to meaningfully include
+  # in this package.
+
+  meta = with lib; {
+    description = "A program designed to fix the disk-space consumption issues that matrix-synapse continues to suffer";
+    homepage = "https://git.cyberia.club/cyberia/matrix-synapse-diskspace-janitor";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ckie ];
+  };
+}
