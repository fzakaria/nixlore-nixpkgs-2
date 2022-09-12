From: "Evgeny Kurnevsky" <kurnevsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shapeshifter-dispatcher: init at 3.0.1
Date: Mon, 12 Sep 2022 21:24:10 +0000
Message-ID: <190981.patch.24ffbcb3f6ed@nixpkgs.nixlore.dev>
In-Reply-To: <190981@nixpkgs.nixlore.dev>
References: <190981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190981/commits/24ffbcb3f6ed64e81b1ad6c14e1dc9369f95413f
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../shapeshifter-dispatcher/default.nix       | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/networking/shapeshifter-dispatcher/default.nix

diff --git a/pkgs/tools/networking/shapeshifter-dispatcher/default.nix b/pkgs/tools/networking/shapeshifter-dispatcher/default.nix
new file mode 100644
index 000000000000..a15ea7e15bd0
--- /dev/null
+++ b/pkgs/tools/networking/shapeshifter-dispatcher/default.nix
@@ -0,0 +1,34 @@
+{ lib, buildGoModule, fetchFromGitHub, fetchpatch, ... }:
+
+buildGoModule rec {
+  pname = "shapeshifter-dispatcher";
+  version = "3.0.1";
+
+  src = fetchFromGitHub {
+    owner = "OperatorFoundation";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-QhPlg0Jh1V9Zea5uo6lUqj/8yhNW/i9m4muaFKn8IZs=";
+  };
+
+  patches = [
+    # go.mod and go.sum files
+    (fetchpatch {
+      url =
+        "https://github.com/OperatorFoundation/shapeshifter-dispatcher/commit/b936dc8004db276a5b639bbe6377895284e8d8c9.patch";
+      sha256 = "sha256-4fJFdY4xYN1ZBOseDidOieGiOpFAabZRyM8icBpkITI=";
+    })
+  ];
+
+  vendorSha256 = "sha256-D1Og94NKf7PG+BJ3ieaZsKzEDo/i6Bx+FjNnAT47g+k=";
+
+  doCheck = false;
+
+  meta = with lib; {
+    description =
+      "The Shapeshifter project provides network protocol shapeshifting technology (also sometimes referred to as obfuscation).";
+    homepage = "https://github.com/OperatorFoundation/shapeshifter-dispatcher";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kurnevsky ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 394192c546f9..ca8912ad8b3c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10908,6 +10908,8 @@ with pkgs;
 
   shadowsocks-v2ray-plugin = callPackage ../tools/networking/shadowsocks-v2ray-plugin { };
 
+  shapeshifter-dispatcher = callPackage ../tools/networking/shapeshifter-dispatcher { };
+
   sharutils = callPackage ../tools/archivers/sharutils { };
 
   shelldap = callPackage ../tools/misc/shelldap { };
