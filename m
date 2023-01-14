From: "Gabriel Fontes" <hi@m7.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-markdown-preview: init at 1.4.0
Date: Sat, 14 Jan 2023 15:21:51 +0000
Message-ID: <210717.patch.36717465e57b@nixpkgs.nixlore.dev>
In-Reply-To: <210717@nixpkgs.nixlore.dev>
References: <210717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210717/commits/36717465e57bca7175f425d92d0a40fd97c47294
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/gh-markdown-preview/default.nix      | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/misc/gh-markdown-preview/default.nix

diff --git a/pkgs/tools/misc/gh-markdown-preview/default.nix b/pkgs/tools/misc/gh-markdown-preview/default.nix
new file mode 100644
index 000000000000..05aee5bfd77d
--- /dev/null
+++ b/pkgs/tools/misc/gh-markdown-preview/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+}:
+
+buildGoModule rec {
+  pname = "gh-markdown-preview";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "yusukebe";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-WAKGtwz0CNqx86YOeLKWwfJiFcRAm1+X5kJOfsPgtjY=";
+  };
+
+  vendorSha256 = "sha256-O6Q9h5zcYAoKLjuzGu7f7UZY0Y5rL2INqFyJT2QZJ/E=";
+
+  ldflags = [ "-s" "-w" "-X github.com/yusukebe/gh-markdown-preview/cmd.Version=${version}" ];
+
+  # Tests require network access
+  doCheck = false;
+
+  meta = {
+    description = "gh extension to preview Markdown that looks like GitHub's";
+    homepage = "https://github.com/yusukebe/gh-markdown-preview";
+    changelog =
+      "https://github.com/yusukebe/gh-markdown-preview/releases/tag/${src.rev}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ misterio77 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1034c5c363c..a2e2eb68ad6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1379,6 +1379,8 @@ with pkgs;
 
   gh-eco = callPackage ../tools/misc/gh-eco { };
 
+  gh-markdown-preview = callPackage ../tools/misc/gh-markdown-preview { };
+
   ghostie = callPackage ../tools/misc/ghostie { };
 
   glooctl = callPackage ../applications/networking/cluster/glooctl { };
