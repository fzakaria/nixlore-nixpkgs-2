From: "Dave Martin" <mail@davemartin.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] 1config: init at 0.21.0
Date: Wed, 19 May 2021 19:12:40 +0000
Message-ID: <123716.patch.08a0c7ede4bc@nixpkgs.nixlore.dev>
In-Reply-To: <123716@nixpkgs.nixlore.dev>
References: <123716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123716/commits/08a0c7ede4bcce5f8b4c17a97fa35ae2209b1949
X-GitHub-Login: DaveWM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/1config/default.nix | 40 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/tools/misc/1config/default.nix

diff --git a/pkgs/tools/misc/1config/default.nix b/pkgs/tools/misc/1config/default.nix
new file mode 100644
index 000000000000..8af3bd9503ee
--- /dev/null
+++ b/pkgs/tools/misc/1config/default.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv
+, autoPatchelfHook
+, fetchurl
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  name = "1config";
+  version = "0.21.0";
+
+  buildInputs = [ stdenv.cc.cc.lib zlib ];
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  src = fetchurl {
+    url = "https://github.com/BrunoBonacci/1config/releases/download/${version}/1cfg-Linux";
+    sha256 = "0rynj8q903i3gypgmyvv43vk0hfz3q7bk2l65pmmk6fhyg9r2r9z";
+    executable = true;
+  };
+
+  uisrc = fetchurl {
+    url = "https://github.com/BrunoBonacci/1config/releases/download/${version}/1cfg-ui-beta";
+    sha256 = "059jf9pm13bsk2cpccdr7pdcg46nbhx83d6wscvbid7p34sl4w6q";
+    executable = true;
+  };
+
+  dontUnpack = true;
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $src $out/bin/1cfg
+    cp $uisrc $out/bin/1cfg-ui-beta
+  '';
+
+  meta = with lib; {
+    description = "A tool and a library to manage application secrets and configuration safely and effectively";
+    homepage = "https://github.com/BrunoBonacci/1config";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ davewm ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d8f9b9a9aab..13d6f3d64f8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -677,6 +677,8 @@ in
 
   _3mux = callPackage ../tools/misc/3mux { };
 
+  _1config = callPackage ../tools/misc/1config { };
+
   _1password = callPackage ../applications/misc/1password { };
 
   _1password-gui = callPackage ../applications/misc/1password-gui { };
