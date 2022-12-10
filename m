From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] russ: init at unstable-2022-11-19
Date: Sat, 10 Dec 2022 14:19:55 +0000
Message-ID: <205478.patch.9f345208434b@nixpkgs.nixlore.dev>
In-Reply-To: <205478@nixpkgs.nixlore.dev>
References: <205478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205478/commits/9f345208434b4e4f97968de46f817e46a85cb7c2
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/feedreaders/russ/default.nix   | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/applications/networking/feedreaders/russ/default.nix

diff --git a/pkgs/applications/networking/feedreaders/russ/default.nix b/pkgs/applications/networking/feedreaders/russ/default.nix
new file mode 100644
index 000000000000..10b106443069
--- /dev/null
+++ b/pkgs/applications/networking/feedreaders/russ/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, stdenv
+, xorg
+, AppKit
+, Security
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "russ";
+  version = "unstable-2022-11-19";
+
+  src = fetchFromGitHub {
+    owner = "ckampfe";
+    repo = "russ";
+    rev = "4648f52847b4f90f1c1eb367efccc143c4dca589";
+    sha256 = "sha256-78LessfHj/RebxbGNARfzXBVmdGMKyPgtK3F7QCFfC8=";
+  };
+
+  cargoSha256 = "sha256-H/lOUGAfSwh4ce06BbJf8tQcTg747hb5/cUzerBaflg=";
+
+  buildInputs = [
+    xorg.libxcb
+  ] ++ lib.optionals stdenv.isDarwin [
+    AppKit
+    Security
+  ];
+
+  # some tests appear to rely on the network
+  doCheck = false;
+
+  meta = with lib; {
+    description = "TUI RSS reader with vim-like controls and a local-first, offline-first focus";
+    homepage = "https://github.com/ckampfe/russ";
+    changelog = "https://github.com/ckampfe/russ/blob/master/CHANGELOG.md";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a71bdc01d07..26c3cf3f8bec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11334,6 +11334,10 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  russ = callPackage ../applications/networking/feedreaders/russ {
+    inherit (darwin.apple_sdk.frameworks) AppKit Security;
+  };
+
   rust-code-analysis = callPackage ../development/tools/rust-code-analysis { };
 
   rust-motd = callPackage ../tools/misc/rust-motd {
