From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nuget2nix: init at unstable-2022-02-08
Date: Wed, 09 Feb 2022 02:22:26 +0000
Message-ID: <158739.patch.df9232b6f2d9@nixpkgs.nixlore.dev>
In-Reply-To: <158739@nixpkgs.nixlore.dev>
References: <158739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158739/commits/df9232b6f2d92cfe6c4d971035c682530c64ebd4
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/nuget2nix/default.nix | 25 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  3 +++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/build-support/nuget2nix/default.nix

diff --git a/pkgs/build-support/nuget2nix/default.nix b/pkgs/build-support/nuget2nix/default.nix
new file mode 100644
index 000000000000..6bc87949b7d8
--- /dev/null
+++ b/pkgs/build-support/nuget2nix/default.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, rustPlatform, fetchFromGitHub, Security }:
+
+rustPlatform.buildRustPackage {
+  pname = "nuget2nix";
+  version = "unstable-2022-02-08";
+
+  src = fetchFromGitHub {
+    owner = "winterqt";
+    repo = "nuget2nix";
+    rev = "d9a28389d93e153047e517738671c9efe35dbd24";
+    sha256 = "0czw20nwjbw719zvznlyls01qzshlcljfg8qfxwxf1w0rpwnbmj8";
+  };
+
+  cargoSha256 = "0jd2m372xwl1hdvqgjjhwp52i04gfs0ga7bip538flr4m5b09504";
+
+  buildInputs = lib.optional stdenv.isDarwin Security;
+
+  meta = with lib; {
+    description = "Generates a Nix expression for `buildDotnetModule`";
+    homepage = "https://github.com/winterqt/nuget2nix";
+    license = licenses.mit;
+    maintainers = with maintainers; [ winter ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 637462d344f8..61d52b5a4a57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -659,6 +659,9 @@ with pkgs;
   buildDotnetPackage = callPackage ../build-support/build-dotnet-package { };
   buildDotnetModule = callPackage ../build-support/build-dotnet-module { };
   nuget-to-nix = callPackage ../build-support/nuget-to-nix { };
+  nuget2nix = callPackage ../build-support/nuget2nix {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
 
   fetchgx = callPackage ../build-support/fetchgx { };
 
