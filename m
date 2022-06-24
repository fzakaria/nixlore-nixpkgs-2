From: "travisdavis-ops" <travisdavismedia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sov: fix default config location
Date: Fri, 24 Jun 2022 16:44:55 +0000
Message-ID: <178882.patch.e52b891189f6@nixpkgs.nixlore.dev>
In-Reply-To: <178882@nixpkgs.nixlore.dev>
References: <178882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178882/commits/e52b891189f631feb2f09de682e0ab23212a6034
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/sov/default.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/tools/wayland/sov/default.nix

diff --git a/pkgs/tools/wayland/sov/default.nix b/pkgs/tools/wayland/sov/default.nix
new file mode 100644
index 000000000000..f125718ab244
--- /dev/null
+++ b/pkgs/tools/wayland/sov/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitHub
+, meson, pkg-config, wayland-scanner, ninja
+, wayland, wayland-protocols, freetype,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sov";
+  version = "0.71";
+
+  src = fetchFromGitHub {
+    owner = "milgra";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-6FdZ3UToeIAARxrOqSWBX+ALrlr4s2J0bj9c3l9ZTyQ=";
+  };
+
+  prePatch = ''
+    substituteInPlace src/sov/main.c --replace '/usr' $out
+  '';
+
+  nativeBuildInputs = [ meson pkg-config wayland-scanner ninja ];
+  buildInputs = [ wayland wayland-protocols freetype ];
+
+  meta = with lib; {
+    description = "An overlay that shows schemas for all workspaces to make navigation in sway easier.";
+    homepage = "https://github.com/milgra/sov";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ travisdavis-ops ];
+  };
+}
