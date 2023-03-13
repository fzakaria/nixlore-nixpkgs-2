From: "cameronfyfe" <cameron.j.fyfe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-repo-manager: init at 0.7.16
Date: Mon, 13 Mar 2023 01:23:06 +0000
Message-ID: <220927.patch.24f803b0462d@nixpkgs.nixlore.dev>
In-Reply-To: <220927@nixpkgs.nixlore.dev>
References: <220927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220927/commits/24f803b0462d7845d10f6cbff9c9d7ca3000d6ce
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-repo-manager/package.nix | 36 ++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-repo-manager/package.nix

diff --git a/pkgs/by-name/gi/git-repo-manager/package.nix b/pkgs/by-name/gi/git-repo-manager/package.nix
new file mode 100644
index 000000000000..9c4c8078a82c
--- /dev/null
+++ b/pkgs/by-name/gi/git-repo-manager/package.nix
@@ -0,0 +1,36 @@
+{
+  pkgs,
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  openssl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage rec {
+
+  pname = "git-repo-manager";
+  version = "0.7.16";
+
+  src = fetchFromGitHub {
+    owner = "hakoerber";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-v8fgTrvgaYQzVDoxfREdkCR/1Kjv4f4mKlCLxXOjkHk=";
+  };
+
+  cargoSha256 = "sha256-APq8qq9B+GOyFiA0uquSB+e8SL1sgxVn6+ZOW2gnZHE=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  meta = {
+    description = "Git tool to manage worktrees and integrate with GitHub and GitLab";
+    homepage = "https://hakoerber.github.io/git-repo-manager";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ cameronfyfe ];
+    mainProgram = "grm";
+  };
+}
