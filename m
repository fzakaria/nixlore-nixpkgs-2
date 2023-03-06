From: "Ruixi-rebirth" <ruixirebirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtube-tui: init at 0.7.0
Date: Mon, 06 Mar 2023 12:14:39 +0000
Message-ID: <219827.patch.2f1861d13183@nixpkgs.nixlore.dev>
In-Reply-To: <219827@nixpkgs.nixlore.dev>
References: <219827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219827/commits/2f1861d131839fa44adbe3f242a8e808d2a1b782
X-GitHub-Login: Ruixi-rebirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/youtube-tui/default.nix             | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/applications/video/youtube-tui/default.nix

diff --git a/pkgs/applications/video/youtube-tui/default.nix b/pkgs/applications/video/youtube-tui/default.nix
new file mode 100644
index 000000000000..9e41f515cd85
--- /dev/null
+++ b/pkgs/applications/video/youtube-tui/default.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, lib
+, fetchCrate
+, rustPlatform
+, pkg-config
+, libsixel
+, libxcb
+, openssl
+, python3
+, pkgs
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "youtube-tui";
+  version = "0.7.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    sha256 = "sha256-Rz13mGqxfCU+6k2Ejvk+ZoaLirDT6VkmAIhvFdNRvuI=";
+  };
+  cargoHash = "sha256-qcWuh8qaOQBBebdX3D01k5yXZfifbFC+ZP0d6bJeOr0=";
+  nativeBuildInputs = [ pkg-config python3 ];
+  buildInputs = [ libsixel libxcb pkg-config openssl pkgs.mpv pkgs.yt-dlp ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "An aesthetically pleasing YouTube TUI written in Rust";
+    homepage = "https://siriusmart.github.io/youtube-tui";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ Ruixi-rebirth ];
+  };
+}
