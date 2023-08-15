From: =?utf-8?q?Philipp_B=C3=B6schen?= <catouc@philipp.boeschen.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-plugin-docs: init at v0.16.0
Date: Tue, 15 Aug 2023 20:29:06 +0000
Message-ID: <249387.patch.a8436f92f335@nixpkgs.nixlore.dev>
In-Reply-To: <249387@nixpkgs.nixlore.dev>
References: <249387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249387/commits/a8436f92f3353d83215aeff385fe03f4f5ce2cdb
X-GitHub-Login: catouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/hashicorp/terraform-plugin-docs/releases/tag/v0.16.0
---
 .../misc/terraform-plugin-docs/default.nix    | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/tools/misc/terraform-plugin-docs/default.nix

diff --git a/pkgs/development/tools/misc/terraform-plugin-docs/default.nix b/pkgs/development/tools/misc/terraform-plugin-docs/default.nix
new file mode 100644
index 000000000000..6517209a350b
--- /dev/null
+++ b/pkgs/development/tools/misc/terraform-plugin-docs/default.nix
@@ -0,0 +1,47 @@
+{ lib, buildGoModule, fetchFromGitHub, makeWrapper, musl, terraform, go, testers, terraform-plugin-docs }:
+
+buildGoModule rec {
+  pname = "terraform-plugin-docs";
+  version = "0.16.0";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "terraform-plugin-docs";
+    rev = "v${version}";
+    hash = "sha256-5vbi69GMgkzvN3aEQbNTbk99rg+kfvAvUrdDsuyIm9s=";
+  };
+
+  subPackages = [ "cmd/tfplugindocs" ];
+  vendorHash = "sha256-AjW6BokLVDkIWXToJ7wNq/g19xKTAfpQ/gVlKCV5qw0=";
+  allowGoReference = true;
+  nativeBuildInputs = [ musl makeWrapper ];
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+    "-X main.commit=${src.rev}"
+    "-linkmode external"
+    "-extldflags '-static -L${musl}/lib'"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/tfplugindocs --prefix PATH : ${lib.makeBinPath [ terraform go ]}
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    command = "tfplugindocs --version";
+    package = terraform-plugin-docs;
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/hashicorp/terraform-plugin-docs";
+    changelog = "https://github.com/hashicorp/terraform-plugin-docs/releases/tag/v${version}";
+    description = "Generate and validate Terraform plugin/provider documentation.";
+    mainProgram = "tfplugindocs";
+    maintainers = with maintainers; [ catouc ];
+    platforms = platforms.linux;
+    license = licenses.mpl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22175e10f4f9..1143fa3b05f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20130,6 +20130,7 @@ with pkgs;
 
   terraform-lsp = callPackage ../development/tools/misc/terraform-lsp { };
   terraform-ls = callPackage ../development/tools/misc/terraform-ls { };
+  terraform-plugin-docs = callPackage ../development/tools/misc/terraform-plugin-docs { };
 
   terraformer = callPackage ../development/tools/misc/terraformer { };
 
