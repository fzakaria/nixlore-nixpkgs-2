From: "Akshay" <nerdy@peppe.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pista: init at v0.1.5
Date: Fri, 09 Apr 2021 16:02:06 +0000
Message-ID: <118914.patch.6d8fcaa53c75@nixpkgs.nixlore.dev>
In-Reply-To: <118914@nixpkgs.nixlore.dev>
References: <118914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118914/commits/6d8fcaa53c75b2b7a7f7f0700e412f4c160ca88e
X-GitHub-Login: oppiliappan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pista/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/misc/pista/default.nix

diff --git a/pkgs/tools/misc/pista/default.nix b/pkgs/tools/misc/pista/default.nix
new file mode 100644
index 000000000000..8837f4cc5839
--- /dev/null
+++ b/pkgs/tools/misc/pista/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, lib, rustPlatform, fetchFromGitHub, openssl, pkg-config }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "pista";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "NerdyPepper";
+    repo = "pista";
+    rev = "v${version}";
+    sha256 = "1nrqgl5r5ja95g5xhfvkvfz72g318pqc7yj4fwl6xnad19smvms0";
+  };
+
+  cargoSha256 = "1qjg4z4nfqmiawczs4p4rf4mq250aqb5brd3hd2jcjdhqajksr90";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  # does not have tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Simple {bash, zsh} prompt for programmers";
+    homepage = "https://github.com/NerdyPepper/pista";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nerdypepper ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d6d875e892a4..06dd28bd27a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25012,6 +25012,8 @@ in
     gtksharp = gtk-sharp-2_0;
   };
 
+  pista = callPackage ../tools/misc/pista { };
+
   pistol = callPackage ../tools/misc/pistol { };
 
   piston-cli = callPackage ../tools/misc/piston-cli { };
