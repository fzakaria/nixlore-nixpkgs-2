From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sauce: init at 1.0.0
Date: Mon, 31 Oct 2022 03:20:39 +0000
Message-ID: <198744.patch.95f3d274952d@nixpkgs.nixlore.dev>
In-Reply-To: <198744@nixpkgs.nixlore.dev>
References: <198744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198744/commits/95f3d274952decef4b8f9880e05fd7ed18d12171
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/sauce/default.nix | 35 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/graphics/sauce/default.nix

diff --git a/pkgs/tools/graphics/sauce/default.nix b/pkgs/tools/graphics/sauce/default.nix
new file mode 100644
index 000000000000..3e2671a6975c
--- /dev/null
+++ b/pkgs/tools/graphics/sauce/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+, installShellFiles
+}:
+
+buildGoModule rec {
+  pname = "sauce";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "cadecuddy";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-DqJirsbNl8bJuuYZN9nKHMDCgs6agkdx7s0o7h90So8=";
+  };
+
+  vendorHash = "sha256-E7fMnrMtOrPPkWwUZ30MvwSmAKxgSb4MpEcqP4zFEck=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd sauce \
+      --bash <($out/bin/sauce completion bash) \
+      --fish <($out/bin/sauce completion fish) \
+      --zsh <($out/bin/sauce completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "A CLI tool that identifies anime from an image";
+    homepage = "https://github.com/cadecuddy/sauce";
+    license = licenses.mit;
+    maintainers = with maintainers; [ zendo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97a851414018..8672bc1ae4a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36992,6 +36992,8 @@ with pkgs;
 
   satysfi = callPackage ../tools/typesetting/satysfi { };
 
+  sauce = callPackage ../tools/graphics/sauce { };
+
   sc-controller = python3Packages.callPackage ../misc/drivers/sc-controller {
     inherit libusb1; # Shadow python.pkgs.libusb1.
   };
