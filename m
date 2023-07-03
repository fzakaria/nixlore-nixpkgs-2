From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] activate-linux-wayland: init at unstable-2023-02-27
Date: Mon, 03 Jul 2023 00:37:34 +0000
Message-ID: <241195.patch.ea3a5fa30f1f@nixpkgs.nixlore.dev>
In-Reply-To: <241195@nixpkgs.nixlore.dev>
References: <241195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241195/commits/ea3a5fa30f1fe8e8175f70f9f97c5e24180b7cfe
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ac/activate-linux-wayland/package.nix     | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ac/activate-linux-wayland/package.nix

diff --git a/pkgs/by-name/ac/activate-linux-wayland/package.nix b/pkgs/by-name/ac/activate-linux-wayland/package.nix
new file mode 100644
index 000000000000..c873a2783ca8
--- /dev/null
+++ b/pkgs/by-name/ac/activate-linux-wayland/package.nix
@@ -0,0 +1,46 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+, pkg-config
+, gtk3
+, gtk-layer-shell
+}:
+
+stdenv.mkDerivation {
+  pname = "activate-linux-wayland";
+  version = "unstable-2023-02-27";
+
+  src = fetchFromGitHub {
+    owner = "Kljunas2";
+    repo = "activate-linux";
+    rev = "8521a85e8b30229635dea58ab053f2b7d674d242";
+    hash = "sha256-0O+zo4caMPhcZd4T/iCW4QKchJde9zhTn4nbCOU4nDw=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk3
+    gtk-layer-shell
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp bin/activate-linux $out/bin/activate-linux
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Activate Linux watermark for Wayland";
+    homepage = "https://github.com/Kljunas2/activate-linux";
+    license = licenses.mit;
+    maintainers = with maintainers; [ donovanglover ];
+    platforms = platforms.linux;
+    mainProgram = "activate-linux";
+  };
+}
