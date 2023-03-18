From: "Vinny Meller" <vinnymeller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmux-sessionizer: Init at 0.2.0
Date: Sat, 18 Mar 2023 09:31:39 +0000
Message-ID: <221798.patch.d80259980587@nixpkgs.nixlore.dev>
In-Reply-To: <221798@nixpkgs.nixlore.dev>
References: <221798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221798/commits/d802599805872ea005b64a71124779a202898ca4
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmux-sessionizer/default.nix | 32 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 +++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/misc/tmux-sessionizer/default.nix

diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
new file mode 100644
index 000000000000..04102746b242
--- /dev/null
+++ b/pkgs/tools/misc/tmux-sessionizer/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, fetchFromGitHub
+, stdenv
+, rustPlatform
+, openssl
+, pkg-config
+, Security
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "tmux-sessionizer";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "jrmoulton";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-FSh3ww5KpktNSvqB3kcIaTxNHypwsVTHze0mgBtuJQE=";
+  };
+
+  cargoSha256 = "sha256-3DyLYegAzNbPpW6MUIDLm1QUqmGg8zH0Ps1dbdaSezs=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security ];
+
+  meta = with lib; {
+    description = "The fastest way to manage projects as tmux sessions";
+    homepage = "https://github.com/jrmoulton/tmux-sessionizer";
+    license = licenses.mit;
+    maintainers = with maintainers; [ vinnymeller ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 510341ddab9c..8da53d8409a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12810,6 +12810,10 @@ with pkgs;
 
   tmux-mem-cpu-load = callPackage ../tools/misc/tmux-mem-cpu-load { };
 
+  tmux-sessionizer = callPackage ../tools/misc/tmux-sessionizer {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
+
   tmux-xpanes = callPackage ../tools/misc/tmux-xpanes { };
 
   tmuxPlugins = recurseIntoAttrs (callPackage ../misc/tmux-plugins { });
