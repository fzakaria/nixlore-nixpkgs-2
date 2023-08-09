From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kickstart: init at 0.4.0
Date: Wed, 09 Aug 2023 16:48:02 +0000
Message-ID: <248160.patch.136ad2c98f1c@nixpkgs.nixlore.dev>
In-Reply-To: <248160@nixpkgs.nixlore.dev>
References: <248160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248160/commits/136ad2c98f1c7a5520dce223345b91f57fa380d9
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kickstart/package.nix | 43 +++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ki/kickstart/package.nix

diff --git a/pkgs/by-name/ki/kickstart/package.nix b/pkgs/by-name/ki/kickstart/package.nix
new file mode 100644
index 000000000000..27bb34e0ff17
--- /dev/null
+++ b/pkgs/by-name/ki/kickstart/package.nix
@@ -0,0 +1,43 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, nix-update-script
+, testers
+, kickstart
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "kickstart";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "Keats";
+    repo = "kickstart";
+    rev = "v${version}";
+    hash = "sha256-GIBSHPIUq+skTx5k+94/K1FJ30BCboWPA6GadgXwp+I=";
+  };
+
+  cargoHash = "sha256-cOcldEte7zxyxzvj7v7uCczs5AQ+v4mMfqmTK9hrv1o=";
+
+  checkFlags = [
+    # remote access
+    "--skip=generation::tests::can_generate_from_remote_repo_with_subdir"
+    "--skip=generation::tests::can_generate_from_remote_repo"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = kickstart;
+    };
+  };
+
+  meta = with lib; {
+    description = "A scaffolding tool to get new projects up and running quickly";
+    homepage = "https://github.com/Keats/kickstart";
+    changelog = "https://github.com/Keats/kickstart/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ gaelreyrol ];
+    mainProgram = "kickstart";
+  };
+}
