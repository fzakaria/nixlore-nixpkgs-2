From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsrt: init at 1.4.1
Date: Sat, 27 Jun 2020 23:30:17 +0000
Message-ID: <91696.patch.2a7773db29be@nixpkgs.nixlore.dev>
In-Reply-To: <91696@nixpkgs.nixlore.dev>
References: <91696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91696/commits/2a7773db29be689945c5bd7cf8a959212e5b79c2
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libsrt/default.nix | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/libsrt/default.nix

diff --git a/pkgs/development/libraries/libsrt/default.nix b/pkgs/development/libraries/libsrt/default.nix
new file mode 100644
index 000000000000..cbc3f600003d
--- /dev/null
+++ b/pkgs/development/libraries/libsrt/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub, cmake, openssl, pkg-config }:
+
+stdenv.mkDerivation rec {
+  pname = "libsrt";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "Haivision";
+    repo = "srt";
+    rev = "v${version}";
+    sha256 = "01xaq44j95kbgqfl41pnybvqy0yq6wd4wdw88ckylzf0nzp977xz";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ openssl ];
+  outputs = [ "out" "dev" ];
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/Haivision/srt";
+    description = "Video transport technology that optimizes streaming performance across unpredictable networks, such as the Internet.";
+    platforms = platforms.unix;
+    license = licenses.mpl20;
+    maintainers = [ maintainers.lukegb ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be456aba81f6..a5bbeda71e60 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13504,6 +13504,8 @@ in
 
   libspiro = callPackage ../development/libraries/libspiro {};
 
+  libsrt = callPackage ../development/libraries/libsrt { };
+
   libssh = callPackage ../development/libraries/libssh { };
 
   libssh2 = callPackage ../development/libraries/libssh2 { };
