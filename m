From: "luca" <luca.kredel@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yoctofetch: init at 2.1.1
Date: Sun, 13 Dec 2026 00:58:08 +0000
Message-ID: <601620.patch.899a1ba42854@nixpkgs.nixlore.dev>
In-Reply-To: <601620@nixpkgs.nixlore.dev>
References: <601620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601620/commits/899a1ba42854854da38cb055fff0d212eb430747
X-GitHub-Login: Phosphenius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addition of [yoctofetch]:

> Fast and low footprint system fetch tool for the Linux UAPI

[yoctofetch]: https://codeberg.org/Phosphenius/yoctofetch
---
 pkgs/by-name/yo/yoctofetch/package.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/yo/yoctofetch/package.nix

diff --git a/pkgs/by-name/yo/yoctofetch/package.nix b/pkgs/by-name/yo/yoctofetch/package.nix
new file mode 100644
index 000000000000..7afb16d7488a
--- /dev/null
+++ b/pkgs/by-name/yo/yoctofetch/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  asciidoctor
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yoctofetch";
+  version = "2.1.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "Phosphenius";
+    repo = "yoctofetch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-T6seBT9F629xEMWJ5mxZGDN47xk6lKNfFfera5vPbFs=";
+  };
+
+  nativeBuildInputs = [ asciidoctor ];
+
+  meta = {
+    description = "Fast and low footprint system fetch tool for the Linux UAPI";
+    longDescription = "This package provides a system fetch tool, similar to `neofetch`, `fastfetch`, etc. It is lightweight and has a focus on performance. It can be used as a greeter by starting it from `~/.bashrc` for example.";
+    license = lib.licenses.agpl3Plus;
+    homepage = "https://phosphenius.codeberg.page/yoctofetch/";
+    changelog = "https://codeberg.org/Phosphenius/yoctofetch/releases/tag/v${finalAttrs.src.tag}";
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    maintainers = with lib.maintainers; [ Phosphenius ];
+    mainProgram = "yoctofetch";
+  };
+})
