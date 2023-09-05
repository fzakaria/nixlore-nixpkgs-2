From: "Quantenzitrone" <quantenzitrone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayland-logout: init at 1.4
Date: Tue, 05 Sep 2023 14:36:50 +0000
Message-ID: <253437.patch.0df47e242e9e@nixpkgs.nixlore.dev>
In-Reply-To: <253437@nixpkgs.nixlore.dev>
References: <253437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253437/commits/0df47e242e9e88be9da6e7778ae829cb383df7ee
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayland-logout/package.nix | 27 ++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/wa/wayland-logout/package.nix

diff --git a/pkgs/by-name/wa/wayland-logout/package.nix b/pkgs/by-name/wa/wayland-logout/package.nix
new file mode 100644
index 0000000000000..22e197a4987a9
--- /dev/null
+++ b/pkgs/by-name/wa/wayland-logout/package.nix
@@ -0,0 +1,27 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  meson,
+  ninja,
+}:
+stdenv.mkDerivation rec {
+  pname = "wayland-logout";
+  version = "1.4";
+  src = fetchFromGitHub {
+    owner = "soreau";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-VSAw6go4v937HWazXfMz8OdHgOnUtrlDXkslsV4eDIg=";
+  };
+  nativeBuildInputs = [meson ninja];
+  meta = with lib; {
+    description = ''
+      A utility designed to kill a single instance of a wayland compositor
+    '';
+    homepage = "https://github.com/soreau/wayland-logout";
+    maintainers = with maintainers; [quantenzitrone];
+    license = with licenses; [mit];
+    platforms = platforms.linux;
+  };
+}
