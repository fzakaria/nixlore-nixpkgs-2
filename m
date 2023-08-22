From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pop-launcher-plugin-duckduckgo-bangs: init at 1.3.0
Date: Tue, 22 Aug 2023 03:11:06 +0000
Message-ID: <250658.patch.a324839eeab0@nixpkgs.nixlore.dev>
In-Reply-To: <250658@nixpkgs.nixlore.dev>
References: <250658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250658/commits/a324839eeab05b4bc08cf01840e3aa7a32561127
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/po/pop-launcher-plugin-duckduckgo-bangs/package.nix

diff --git a/pkgs/by-name/po/pop-launcher-plugin-duckduckgo-bangs/package.nix b/pkgs/by-name/po/pop-launcher-plugin-duckduckgo-bangs/package.nix
new file mode 100644
index 0000000000000..a7bccd49e83c4
--- /dev/null
+++ b/pkgs/by-name/po/pop-launcher-plugin-duckduckgo-bangs/package.nix
@@ -0,0 +1,34 @@
+{ lib, fetchFromGitHub, rustPlatform, makeWrapper, curl }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "pop-launcher-plugin-duckduckgo-bangs";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "foo-dogsquared";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-RddxnoFKe7Ht+LICMdNi2GeOp95n1hSTIfc3/q+pyyo=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # Configuring the plugin.
+  postInstall = ''
+    install -Dm644 src/plugin.ron -t $out/share/pop-launcher/plugins/bangs
+    mv $out/bin/bangs $out/share/pop-launcher/plugins/bangs
+
+    wrapProgram $out/share/pop-launcher/plugins/bangs/bangs \
+      --prefix PATH : "${lib.makeBinPath [ curl ]}"
+  '';
+
+  cargoSha256 = "sha256-qzlZ0dbdfZwEBuQXIUndVFye6RdX8aI39D/UCagMfZg=";
+  meta = with lib; {
+    description = "Pop launcher for searching with Duckduckgo bangs";
+    homepage =
+      "https://github.com/foo-dogsquared/pop-launcher-plugin-duckduckgo-bangs";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ foo-dogsquared ];
+    platforms = platforms.linux;
+  };
+}
