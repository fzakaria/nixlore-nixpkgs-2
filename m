From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] misc-gitology: init at unstable-2024-08-26
Date: Mon, 28 Aug 2023 17:32:48 +0000
Message-ID: <252010.patch.20d91e054571@nixpkgs.nixlore.dev>
In-Reply-To: <252010@nixpkgs.nixlore.dev>
References: <252010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252010/commits/20d91e0545716ed2b215f6be05a9a29d045c246f
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://blog.aloni.org/posts/gitology-1-git-flip-history/
https://github.com/da-x/misc-gitology
---
 pkgs/by-name/mi/misc-gitology/package.nix | 45 +++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/mi/misc-gitology/package.nix

diff --git a/pkgs/by-name/mi/misc-gitology/package.nix b/pkgs/by-name/mi/misc-gitology/package.nix
new file mode 100644
index 0000000000000..c3365b575a8a6
--- /dev/null
+++ b/pkgs/by-name/mi/misc-gitology/package.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  perl,
+  python3,
+}:
+stdenv.mkDerivation {
+  pname = "misc-gitology";
+  version = "unstable-2024-08-26";
+
+  src = fetchFromGitHub {
+    owner = "da-x";
+    repo = "misc-gitology";
+    rev = "8f6b200ed5f4d39f86026cf050f325d5f5713950";
+    hash = "sha256-6LoMJUOyBpP1HvVXNahEQlN1JKC9KflcOH9QWIi4M6s=";
+  };
+
+  dontBuild = true;
+
+  buildInputs = [
+    python3
+    # For `git-find-blob`:
+    perl
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    find . \
+      -type f \
+      -executable \
+      -maxdepth 1 \
+      -exec install --target-directory=$out/bin/ {} +
+  '';
+
+  meta = with lib; {
+    description = "Assortment of scripts around Git";
+    homepage = "https://github.com/da-x/misc-gitology";
+    license = [ licenses.bsd2 ];
+    maintainers = [ maintainers._9999years ];
+  };
+
+  passthru.updateScript = nix-update-script { };
+}
