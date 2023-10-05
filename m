From: "Mattys Gervais" <mattysgervais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protonup-rs: init at 0.6.0
Date: Thu, 05 Oct 2023 21:25:53 +0000
Message-ID: <259260.patch.4d388a53ee2d@nixpkgs.nixlore.dev>
In-Reply-To: <259260@nixpkgs.nixlore.dev>
References: <259260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259260/commits/4d388a53ee2d02c0df48a241d88c4f5f033c17d6
X-GitHub-Login: liperium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/protonup-rs/default.nix | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/applications/misc/protonup-rs/default.nix

diff --git a/pkgs/applications/misc/protonup-rs/default.nix b/pkgs/applications/misc/protonup-rs/default.nix
new file mode 100644
index 000000000000..e8f9b1a07572
--- /dev/null
+++ b/pkgs/applications/misc/protonup-rs/default.nix
@@ -0,0 +1,33 @@
+{ config
+, pkgs
+, lib
+, fetchFromGitHub
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "protonup-rs";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "auyer";
+    repo = "Protonup-rs";
+    rev = "main";
+    sha256 = "sha256-IDxFK0+p5OFycKJHpw+QNCEIIF0bRRLO7tZzwiQ4IaA=";
+  };
+
+  cargoSha256 = "sha256-0oaE5ZmKozEr41SNOcyz0yynUov+ynu2RlSUNLsv4yE=";
+
+  # Can't seem to make test work when enabled? Network access?
+  # github::tests::test_fetch_data_from_tag
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Lib, CLI and GUI(wip) program to automate the installation and update of Proton-GE";
+    homepage = "https://github.com/auyer/Protonup-rs/";
+    mainProgram = "protonup-rs";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ liperium ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
