From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastobooper: init at 1.0.0
Date: Wed, 27 Apr 2022 14:29:17 +0000
Message-ID: <170634.patch.c1c9e1aafac5@nixpkgs.nixlore.dev>
In-Reply-To: <170634@nixpkgs.nixlore.dev>
References: <170634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170634/commits/c1c9e1aafac51fc8b2bd71cbd5e9dd5e94204f70
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/mastobooper/default.nix | 26 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/audio/mastobooper/default.nix

diff --git a/pkgs/tools/audio/mastobooper/default.nix b/pkgs/tools/audio/mastobooper/default.nix
new file mode 100644
index 000000000000..49cc888778f7
--- /dev/null
+++ b/pkgs/tools/audio/mastobooper/default.nix
@@ -0,0 +1,26 @@
+{ lib, rustPlatform, fetchFromGitHub, pkg-config, alsaLib }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mastobooper";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "ckiee";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-EA+5aEcME0uhMFAINmDZTZ786QywZKCdtXZzg/lo3JQ=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ alsaLib ];
+
+  cargoSha256 = "sha256-HLXoJo96zkUWi6gbM6zezuGbmiftiSii9gZ5pUBDoGQ=";
+
+  meta = with lib; {
+    description =
+      "Occasionally play a bunch of different mastoboops from all directions";
+    homepage = "https://github.com/ckiee/mastobooper";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ ckie ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 705900fdbd0e..874385b3a2f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15433,6 +15433,8 @@ with pkgs;
 
   massif-visualizer = libsForQt5.callPackage ../development/tools/analysis/massif-visualizer { };
 
+  mastobooper = callPackage ../tools/audio/mastobooper { };
+
   mastodon-archive = callPackage ../tools/backup/mastodon-archive { };
 
   maven = maven3;
