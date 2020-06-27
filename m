From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rumatui: init at 0.1.18
Date: Sat, 27 Jun 2020 00:36:55 +0000
Message-ID: <91644.patch.fdc6a542d0f2@nixpkgs.nixlore.dev>
In-Reply-To: <91644@nixpkgs.nixlore.dev>
References: <91644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91644/commits/fdc6a542d0f2548a616666e22ba20a267f481877
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/rumatui/default.nix    | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/rumatui/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/rumatui/default.nix b/pkgs/applications/networking/instant-messengers/rumatui/default.nix
new file mode 100644
index 000000000000..7dd91c2ce176
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/rumatui/default.nix
@@ -0,0 +1,31 @@
+{ stdenv
+, fetchFromGitHub
+, rustPlatform
+, pkgconfig
+, openssl
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rumatui";
+  version = "0.1.18";
+
+  src = fetchFromGitHub {
+    owner = "DevinR528";
+    repo = "rumatui";
+    rev = version;
+    sha256 = "1azqqcb1bgaa9gnb8ym7xfghh7i9wrn188bdzwnlfcdaj16i8rf3";
+  };
+
+  cargoSha256 = "08819s3c188wdmd5zwp2ca596abygrs014i0slccipwd2l59ci0m";
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  buildInputs = [ openssl ];
+
+  meta = with stdenv.lib; {
+    description = "WIP Command line Matrix client using matrix-rust-sdk";
+    homepage = "https://github.com/DevinR528/rumatui";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ colemickens ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35ad62548bc8..81f76e90d2ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2302,6 +2302,8 @@ in
     libmaxminddb = null;
   };
 
+  rumatui = callPackage ../applications/networking/instant-messengers/rumatui { };
+
   xmousepasteblock = callPackage ../tools/X11/xmousepasteblock { };
 
   mar1d = callPackage ../games/mar1d { } ;
