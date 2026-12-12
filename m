From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.shopify.ruby-lsp: fix lsp server startup
Date: Sat, 12 Dec 2026 22:28:02 +0000
Message-ID: <601555.patch.086280ee7c69@nixpkgs.nixlore.dev>
In-Reply-To: <601555@nixpkgs.nixlore.dev>
References: <601555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601555/commits/086280ee7c69707bc874c62df60bc8ce08fd28d2
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 .../editors/vscode/extensions/default.nix     | 13 +---
 .../extensions/shopify.ruby-lsp/default.nix   | 60 +++++++++++++++++++
 2 files changed, 61 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/shopify.ruby-lsp/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4a88f6cb3cb9..ec554f0be375 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4361,18 +4361,7 @@ let
         };
       };
 
-      shopify.ruby-lsp = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "shopify";
-          name = "ruby-lsp";
-          version = "0.10.8";
-          hash = "sha256-dEfBaXvAxI9JdAMBdZRZ1Fk/QjaSZPTs/okE8FGcQNU=";
-        };
-        meta = {
-          description = "VS Code plugin for connecting with the Ruby LSP";
-          license = lib.licenses.mit;
-        };
-      };
+      shopify.ruby-lsp = callPackage ./shopify.ruby-lsp { };
 
       shyykoserhiy.vscode-spotify = buildVscodeMarketplaceExtension {
         mktplcRef = {
diff --git a/pkgs/applications/editors/vscode/extensions/shopify.ruby-lsp/default.nix b/pkgs/applications/editors/vscode/extensions/shopify.ruby-lsp/default.nix
new file mode 100644
index 000000000000..81a752eec7a8
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/shopify.ruby-lsp/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  vscode-utils,
+  jq,
+  moreutils,
+  ruby-lsp,
+}:
+
+let
+  inherit (ruby-lsp) ruby;
+  gemPath = lib.makeSearchPath ruby.gemPath (lib.closePropagation [ ruby-lsp ]);
+in
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    publisher = "shopify";
+    name = "ruby-lsp";
+    version = "0.10.8";
+    hash = "sha256-dEfBaXvAxI9JdAMBdZRZ1Fk/QjaSZPTs/okE8FGcQNU=";
+  };
+
+  nativeBuildInputs = [
+    jq
+    moreutils
+  ];
+
+  postPatch = ''
+    # Fall back to Nix's Ruby if activation fails. The launcher can still
+    # start the server when Bundler cannot install a project's native gems.
+    jq '
+      .contributes.configuration.properties."rubyLsp.rubyExecutablePath".default = "${lib.getExe ruby}" |
+      .contributes.configuration.properties."rubyLsp.featureFlags".default.launcher = true
+    ' package.json | sponge package.json
+
+    # The launcher re-execs Ruby, so it needs the gems in GEM_PATH as well
+    # as the executable in PATH. Keep other Rubies on their own gems.
+    cat - activation.rb <<'RUBY' | sponge activation.rb
+    paths = ENV.fetch("PATH").split(File::PATH_SEPARATOR)
+    if Gem.ruby == "${lib.getExe ruby}"
+      paths.unshift("${ruby-lsp}/bin", "${ruby}/bin")
+      gems = "${gemPath}".split(File::PATH_SEPARATOR)
+      ENV["GEM_PATH"] = (Gem.path | gems).join(File::PATH_SEPARATOR)
+    end
+    paths.push(Gem.bindir, Gem.bindir(Gem.user_dir))
+    ENV["PATH"] = paths.uniq.join(File::PATH_SEPARATOR)
+    RUBY
+
+    # Nix manages the packaged server, so skip the global gem installer.
+    substituteInPlace out/extension.js \
+      --replace-fail 'async installOrUpdateServer(e){' \
+        'async installOrUpdateServer(e){if(this.ruby.env.PATH.startsWith("${ruby-lsp}/bin:"))return;'
+  '';
+
+  meta = {
+    description = "Visual Studio Code extension for Ruby LSP";
+    homepage = "https://github.com/Shopify/ruby-lsp";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=Shopify.ruby-lsp";
+    changelog = "https://github.com/Shopify/ruby-lsp/releases";
+    license = lib.licenses.mit;
+  };
+}
