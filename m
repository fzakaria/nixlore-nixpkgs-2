From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/61] googletest: init at 1.13.0
Date: Mon, 30 Jan 2023 10:01:47 +0000
Message-ID: <213532.patch.618bbe306d47@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/618bbe306d47e8d8c2b724af3cc8eb58894cf622
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/googletest/default.nix          | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/googletest/default.nix

diff --git a/pkgs/development/libraries/googletest/default.nix b/pkgs/development/libraries/googletest/default.nix
new file mode 100644
index 000000000000..f9a46e782984
--- /dev/null
+++ b/pkgs/development/libraries/googletest/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "googletest";
+  version = "1.13.0";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    rev = "v${version}";
+    sha256 = "sha256-LVLEn+e7c8013pwiLzJiiIObyrlbBHYaioO/SWbItPQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    homepage = "https://github.com/google/googletest";
+    description = "Google Testing and Mocking Framework";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ milahu ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3651bf33e4a9..37d92f8cff59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7715,6 +7715,8 @@ with pkgs;
 
   google-guest-configs = callPackage ../tools/virtualization/google-guest-configs { };
 
+  googletest = callPackage ../development/libraries/googletest { };
+
   gdown = with python3Packages; toPythonApplication gdown;
 
   gopro = callPackage ../tools/video/gopro { };
