From: "llathasa-veleth" <llathasa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] profetch: init at v0.1.6
Date: Thu, 12 Aug 2021 11:36:12 +0000
Message-ID: <133616.patch.1bf1d81053f9@nixpkgs.nixlore.dev>
In-Reply-To: <133616@nixpkgs.nixlore.dev>
References: <133616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133616/commits/1bf1d81053f99800c3bcf22e90faba74ea11fcbb
X-GitHub-Login: q60
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/profetch/default.nix | 34 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/misc/profetch/default.nix

diff --git a/pkgs/tools/misc/profetch/default.nix b/pkgs/tools/misc/profetch/default.nix
new file mode 100644
index 000000000000..52211ee1c68a
--- /dev/null
+++ b/pkgs/tools/misc/profetch/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib
+, fetchFromGitHub, gprolog }:
+
+stdenv.mkDerivation rec {
+  pname = "profetch";
+  version = "v0.1.6";
+
+  src = fetchFromGitHub {
+    owner = "RustemB";
+    repo = "profetch";
+    rev = "v0.1.6";
+    sha256 = "1clh3l50wz6mlrw9kx0wh2bbhnz6bsksyh4ngz7givv4y3g9m702";
+  };
+
+  buildInputs = [ gprolog ];
+
+  buildPhase = ''
+    gplc profetch.pl --no-top-level            \
+                     --no-debugger --no-fd-lib \
+                     --no-fd-lib-warn --min-size -o profetch
+  '';
+
+  installPhase = ''
+    install -Dm755 -t $out/bin profetch
+  '';
+
+  meta = with lib; {
+    description = "System Information Fetcher Written in GNU/Prolog";
+    homepage = "https://github.com/RustemB/profetch";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = [ maintainers.vel ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c7a13f08702..86c317322b7a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3253,6 +3253,8 @@ with pkgs;
     inherit (darwin) libiconv;
   };
 
+  profetch = callPackage ../tools/misc/profetch { };
+
   psrecord = python3Packages.callPackage ../tools/misc/psrecord {};
 
   reg = callPackage ../tools/virtualization/reg { };
