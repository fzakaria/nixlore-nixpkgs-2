From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jhide: init at 0.1.0-unstable-2021-05-01
Date: Fri, 30 Jun 2023 18:07:15 +0000
Message-ID: <240771.patch.af40a058c4d2@nixpkgs.nixlore.dev>
In-Reply-To: <240771@nixpkgs.nixlore.dev>
References: <240771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240771/commits/af40a058c4d21fa3562d5c7735f818144af8525b
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jh/jhide/package.nix | 69 +++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/jh/jhide/package.nix

diff --git a/pkgs/by-name/jh/jhide/package.nix b/pkgs/by-name/jh/jhide/package.nix
new file mode 100644
index 000000000000..61d1104828c2
--- /dev/null
+++ b/pkgs/by-name/jh/jhide/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  fetchFromGitLab,
+  writeText,
+  sbcl,
+  asdf,
+}:
+sbcl.buildASDFSystem {
+  pname = "jhide";
+  version = "0.1.0-unstable-2021-05-01";
+
+  src = fetchFromGitLab {
+    owner = "jgkamat";
+    repo = "jhide";
+    rev = "93f364a39c326620d5a2c7a598af0f6967c47ae5";
+    hash = "sha256-iuuuXUSz9rhv1kYCQ+FewegWUaVdjvO8S4uo4R5pV1Y=";
+  };
+
+  lispLibs = with sbcl.pkgs; [
+    parenscript
+    str
+    unix-opts
+    alexandria
+    arrow-macros
+    cl-json
+  ];
+
+  buildScript = writeText "build-jhide.lisp" ''
+    (load "${asdf}/lib/common-lisp/asdf/build/asdf.lisp")
+
+    (asdf:load-system 'jhide)
+
+    ;; Prevents "cannot create /homeless-shelter" error
+    (asdf:disable-output-translations)
+
+    (sb-ext:save-lisp-and-die
+      "jhide"
+      :purify t
+      #+sb-core-compression :compression
+      #+sb-core-compression t
+      :executable t
+
+      ;; Prevent --help from being intercepted by sbcl
+      :save-runtime-options t
+
+      :toplevel #'jhide:main)
+  '';
+
+  flags = [
+    "--noinform"
+    "--non-interactive"
+    "--end-toplevel-options"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp jhide $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Tool for creating Greasemonkey scripts from AdBlock Plus element filtering lists";
+    homepage = "https://gitlab.com/jgkamat/jhide";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ somasis ];
+    mainProgram = "jhide";
+  };
+}
