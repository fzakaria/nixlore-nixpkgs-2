From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatfiles: init at 2020-06-16
Date: Tue, 16 Jun 2020 06:49:45 +0000
Message-ID: <90583.patch.25559f601b85@nixpkgs.nixlore.dev>
In-Reply-To: <90583@nixpkgs.nixlore.dev>
References: <90583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90583/commits/25559f601b85fd2b0d3e4bedfdbd85809ee3d301
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>

fixup! whatfiles: init at 2020-06-16
fixup! whatfiles: init at 2020-06-16
fixup! whatfiles: init at 2020-06-16
edited by tomberek
---
 pkgs/tools/misc/whatfiles/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/misc/whatfiles/default.nix

diff --git a/pkgs/tools/misc/whatfiles/default.nix b/pkgs/tools/misc/whatfiles/default.nix
new file mode 100644
index 000000000000..b5c111a55c27
--- /dev/null
+++ b/pkgs/tools/misc/whatfiles/default.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchFromGitHub, makeWrapper}:
+
+stdenv.mkDerivation {
+  pname = "whatfiles-unstable";
+  version = "2020-06-16";
+
+  src = fetchFromGitHub {
+    owner = "spieglt";
+    repo = "whatfiles";
+    rev  = "2e12e73fec9683d95397b032fc3220ee00377ccc";
+    sha256 = "1l326ra8x38f3v99b7izcg6rwrl6dxps9xbp6ca0r711fdgaf1lg";
+  };
+
+  installPhase = ''
+    install -Dm755 bin/whatfiles $out/bin/whatfiles
+  '';
+
+  meta = with lib; {
+    description = "Log what files are accessed by any Linux process";
+    homepage = "https://github.com/spieglt/whatfiles";
+    maintainers = [ maintainers.matthiasbeyer ];
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f1dc0cf1da0..b689f06ad8fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13067,6 +13067,8 @@ in
 
   vtable-dumper = callPackage ../development/tools/misc/vtable-dumper { };
 
+  whatfiles = callPackage ../tools/misc/whatfiles { };
+
   whatstyle = callPackage ../development/tools/misc/whatstyle {
     inherit (llvmPackages) clang-unwrapped;
   };
