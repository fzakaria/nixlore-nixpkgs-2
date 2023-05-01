From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.github-copilot-cli-fish: init at 0.1.33
Date: Mon, 01 May 2023 17:44:10 +0000
Message-ID: <229329.patch.906025e445ee@nixpkgs.nixlore.dev>
In-Reply-To: <229329@nixpkgs.nixlore.dev>
References: <229329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229329/commits/906025e445ee67878cd69896c4e0275dc92af2ed
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix          |  2 ++
 .../fish/plugins/github-copilot-cli-fish.nix  | 20 +++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/github-copilot-cli-fish.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index e6b7db5966a8..3c3a99b35e56 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -32,6 +32,8 @@ lib.makeScope newScope (self: with self; {
 
   fzf-fish = callPackage ./fzf-fish.nix { };
 
+  github-copilot-cli-fish = callPackage ./github-copilot-cli-fish.nix { };
+
   grc = callPackage ./grc.nix { };
 
   humantime-fish = callPackage ./humantime-fish.nix { };
diff --git a/pkgs/shells/fish/plugins/github-copilot-cli-fish.nix b/pkgs/shells/fish/plugins/github-copilot-cli-fish.nix
new file mode 100644
index 000000000000..83192ad092f5
--- /dev/null
+++ b/pkgs/shells/fish/plugins/github-copilot-cli-fish.nix
@@ -0,0 +1,20 @@
+{ lib, buildFishPlugin, fetchFromGitHub }:
+
+buildFishPlugin rec {
+  pname = "github-copilot-cli.fish";
+  version = "0.1.33";
+
+  src = fetchFromGitHub {
+    owner = "z11i";
+    repo = pname;
+    rev = version;
+    hash = "sha256-dhACPlFrw1Z0dW0eA0IMnOelYJc7Fyz2D9u+rL1pyiM=";
+  };
+
+  meta = with lib; {
+    description = "GitHub Copilot CLI aliases for Fish Shell";
+    homepage = "https://github.com/z11i/github-copilot-cli.fish";
+    license = licenses.asl20;
+    maintainers = [ maintainers.malo ];
+  };
+}
