From: "Gabe Dunn" <gabe@sent.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] slurm: init at 0.4.4
Date: Tue, 26 Sep 2023 01:44:23 +0000
Message-ID: <257360.patch.dcb513f1f6b6@nixpkgs.nixlore.dev>
In-Reply-To: <257360@nixpkgs.nixlore.dev>
References: <257360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257360/commits/dcb513f1f6b61b2ac782d28c48f4f7e1769f9aad
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slurm/package.nix | 38 +++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/sl/slurm/package.nix

diff --git a/pkgs/by-name/sl/slurm/package.nix b/pkgs/by-name/sl/slurm/package.nix
new file mode 100644
index 000000000000..07b11d9bc1b3
--- /dev/null
+++ b/pkgs/by-name/sl/slurm/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ncurses6
+, ninja
+}:
+
+stdenv.mkDerivation rec {
+  pname = "slurm";
+  version = "0.4.4";
+  src = fetchFromGitHub {
+    owner = "mattthias";
+    repo = "slurm";
+    rev = "upstream/${version}";
+    hash = "sha256-w77SIXFctMwwNw9cQm0HQaEaMs/5NXQjn1LpvkpCCB8=";
+  };
+
+  buildInputs = [meson ncurses6 ninja];
+
+  buildPhase = ''
+    meson setup
+    meson compile
+  '';
+
+  installPhase = ''
+    meson install
+  '';
+
+  meta = with lib; {
+    description = "yet another network load monitor";
+    homepage = "https://github.com/mattthias/slurm";
+    license = licenses.gpl2Only;
+    platforms = with platforms; [ linux ];
+    maintainers = with lib.maintainers; [ redxtech ];
+  };
+}
+
