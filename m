From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/50] qrtool: add shell completions and man pages
Date: Fri, 28 Jul 2023 18:38:40 +0000
Message-ID: <245923.patch.844b15006a65@nixpkgs.nixlore.dev>
In-Reply-To: <245923@nixpkgs.nixlore.dev>
References: <245923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245923/commits/844b15006a655b62e9d529dc1cd929a986d0c638
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrtool/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qr/qrtool/package.nix b/pkgs/by-name/qr/qrtool/package.nix
index 182bd1a4ea57..31bc57b89ee3 100644
--- a/pkgs/by-name/qr/qrtool/package.nix
+++ b/pkgs/by-name/qr/qrtool/package.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , rustPlatform
 , asciidoctor
+, installShellFiles
 }: let
   name = "qrtool";
   version = "0.8.5";
@@ -19,7 +20,17 @@ in rustPlatform.buildRustPackage {
 
   cargoSha256 = "sha256-JOnvlabCr3fZsIIRc2qTjf50Ga83zL8Aoo2sqzMBs7g=";
 
-  nativeBuildInputs = [ asciidoctor ];
+  nativeBuildInputs = [ asciidoctor installShellFiles ];
+
+  postInstall = ''
+    # Built by ./build.rs using `asciidoctor`
+    installManPage ./target/*/release/build/${name}*/out/*.?
+
+    installShellCompletion --cmd ${name} \
+      --bash <($out/bin/${name} --generate-completion bash) \
+      --fish <($out/bin/${name} --generate-completion fish) \
+      --zsh <($out/bin/${name} --generate-completion zsh)
+  '';
 
   meta = with lib; {
     maintainers = with maintainers; [ philiptaron ];
