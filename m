From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] license-cli: init at 3.0.0
Date: Sat, 22 Apr 2023 08:12:09 +0000
Message-ID: <227566.patch.e82387e64bc3@nixpkgs.nixlore.dev>
In-Reply-To: <227566@nixpkgs.nixlore.dev>
References: <227566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227566/commits/e82387e64bc3d795a66b80c5ff335035206c9679
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/license-cli/default.nix | 57 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/tools/misc/license-cli/default.nix

diff --git a/pkgs/tools/misc/license-cli/default.nix b/pkgs/tools/misc/license-cli/default.nix
new file mode 100644
index 000000000000..586ef7508f4d
--- /dev/null
+++ b/pkgs/tools/misc/license-cli/default.nix
@@ -0,0 +1,57 @@
+{ stdenv
+, lib
+, fetchFromSourcehut
+, rustPlatform
+, installShellFiles
+, scdoc
+, makeWrapper
+
+# Script dependencies.
+, fzf
+, wl-clipboard
+, xclip
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "license-cli";
+  version = "3.0.0";
+
+  src = fetchFromSourcehut {
+    owner = "~zethra";
+    repo = "license";
+    rev = version;
+    hash = "sha256-M5ypymJ99T4Vc7XSmqNb69yBLgSYu9I+6FEQvtFGUf0=";
+  };
+
+  cargoHash = "sha256-me4xPP6fO1D+vvR9XZg2EHieY7OU2HHQ4P0nkk/IKpE=";
+
+  nativeBuildInputs = [ installShellFiles makeWrapper ];
+
+  preInstall = ''
+    ${scdoc}/bin/scdoc < doc/license.scd > license.1
+  '';
+
+  postInstall = ''
+    installShellCompletion completions/license.{bash,fish}
+    installShellCompletion --zsh completions/_license
+    installManPage ./license.1
+
+    install -Dm0755 ./scripts/set-license -t $out/bin
+    wrapProgram $out/bin/set-license \
+      --prefix PATH : "$out/bin" \
+      --prefix PATH : ${lib.makeBinPath [ fzf ]}
+
+    install -Dm0755 ./scripts/copy-header -t $out/bin
+    wrapProgram $out/bin/copy-header \
+      --prefix PATH : "$out/bin" \
+      --prefix PATH : ${lib.makeBinPath [ wl-clipboard xclip ]}
+  '';
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~zethra/license";
+    description = "Command-line tool to easily add license to your project";
+    license = licenses.mpl20;
+    mainProgram = "license";
+    maintainers = with maintainers; [ foo-dogsquared ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68a68431ac68..31dea953742f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1574,6 +1574,8 @@ with pkgs;
 
   kubevirt = callPackage ../tools/virtualization/kubevirt { };
 
+  license-cli = callPackage ../tools/misc/license-cli { };
+
   license-generator = callPackage ../tools/misc/license-generator { };
 
   linux-router = callPackage ../tools/networking/linux-router { };
