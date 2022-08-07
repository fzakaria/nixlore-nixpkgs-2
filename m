From: "tirex" <tirexgta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xdp-tools: init at 1.2.5
Date: Sun, 07 Aug 2022 14:20:14 +0000
Message-ID: <185559.patch.6f19e6eb5469@nixpkgs.nixlore.dev>
In-Reply-To: <185559@nixpkgs.nixlore.dev>
References: <185559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185559/commits/6f19e6eb5469ab077c69fc28e5f4d43e3265c324
X-GitHub-Login: RealTirex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/xdp-tools/default.nix | 67 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/tools/networking/xdp-tools/default.nix

diff --git a/pkgs/tools/networking/xdp-tools/default.nix b/pkgs/tools/networking/xdp-tools/default.nix
new file mode 100644
index 000000000000..c388b3019e30
--- /dev/null
+++ b/pkgs/tools/networking/xdp-tools/default.nix
@@ -0,0 +1,67 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, libbpf
+, elfutils
+, libelf
+, zlib
+, libpcap
+, clang
+, llvm
+, gnumake
+, gcc
+, pkgconfig
+, m4
+, emacs-nox
+, wireshark-cli
+}:
+stdenv.mkDerivation rec {
+  pname = "xdp-tools";
+  version = "1.2.5";
+
+  src = fetchFromGitHub {
+    owner = "xdp-project";
+    repo = "xdp-tools";
+    rev = "v${version}";
+    sha256 = "sha256-Kyay5j+87nOZ9C+DI8MI6zhkWqspIHiTfW9Di5uVWzY=";
+  };
+
+  buildInputs = [
+    libbpf
+    elfutils
+    libelf
+    libpcap
+    zlib
+  ];
+
+  nativeBuildInputs = [
+    clang
+    llvm
+    gnumake
+    gcc
+    pkgconfig
+    m4
+    emacs-nox
+    wireshark-cli
+  ];
+
+  BPF_CFLAGS = "-fno-stack-protector -Wno-error=unused-command-line-argument";
+  PRODUCTION = 1;
+  DYNAMIC_LIBXDP = 1;
+  FORCE_SYSTEM_LIBBPF = 1;
+  FORCE_EMACS = 1;
+
+  installPhase = ''
+    export PREFIX=$out
+
+    make install
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/xdp-project/xdp-tools";
+    description = "Library and utilities for use with XDP";
+    license = with licenses; [ gpl2 lgpl21 bsd2 ];
+    maintainers = with maintainers; [ tirex ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b942c9368456..1e4de5d69fc1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11987,6 +11987,8 @@ with pkgs;
 
   xdg-launch = callPackage ../applications/misc/xdg-launch { };
 
+  xdp-tools = callPackage ../tools/networking/xdp-tools { };
+
   xkbvalidate = callPackage ../tools/X11/xkbvalidate { };
 
   xkeysnail = callPackage ../tools/X11/xkeysnail { };
