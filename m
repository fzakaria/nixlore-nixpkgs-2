From: "Edgar B" <39066502+Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vcpkg-tool: init at 2023-08-02
Date: Thu, 29 Jun 2023 14:15:12 +0000
Message-ID: <240543.patch.597767bc5669@nixpkgs.nixlore.dev>
In-Reply-To: <240543@nixpkgs.nixlore.dev>
References: <240543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240543/commits/597767bc56697b12d9edb15c8c3765ba6666fca9
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vcpkg-tool/default.nix | 86 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/tools/vcpkg-tool/default.nix

diff --git a/pkgs/development/tools/vcpkg-tool/default.nix b/pkgs/development/tools/vcpkg-tool/default.nix
new file mode 100644
index 000000000000..4b123d1b70f0
--- /dev/null
+++ b/pkgs/development/tools/vcpkg-tool/default.nix
@@ -0,0 +1,86 @@
+{ autoconf
+, automake
+, bash
+, cacert
+, cmake
+, cmakerc
+, coreutils
+, curl
+, fetchFromGitHub
+, fmt
+, gcc
+, git
+, gnumake
+, gzip
+, lib
+, makeWrapper
+, meson
+, ninja
+, perl
+, pkg-config
+, python3
+, stdenv
+, zip
+, zstd
+}:
+let
+  # These are the most common binaries used by vcpkg
+  # If a port requires a binary that is not in this list,
+  # it can be added by an overlay
+  runtimeDeps = [
+    autoconf
+    automake
+    bash
+    cacert
+    coreutils
+    curl
+    cmake
+    gcc
+    git
+    gnumake
+    gzip
+    meson
+    ninja
+    perl
+    pkg-config
+    python3
+    zip
+    zstd
+  ];
+in
+stdenv.mkDerivation {
+  pname = "vcpkg-tool";
+  version = "2023-08-02";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "vcpkg-tool";
+    rev = "2023-08-02";
+    hash = "sha256-HlmqJ/rRlfRR6tJNJVaCcwdQmNboMNsXbuJ1LepfdOQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    cmakerc
+    fmt
+    ninja
+    makeWrapper
+  ];
+
+  cmakeFlags = [
+    "-DVCPKG_DEPENDENCY_EXTERNAL_FMT=ON"
+    "-DVCPKG_DEPENDENCY_CMAKERC=ON"
+  ];
+
+  postFixup = ''
+    # add the runtime dependencies to the PATH
+    wrapProgram $out/bin/vcpkg --set PATH ${lib.makeBinPath runtimeDeps}
+  '';
+
+  meta = with lib; {
+    description = "Components of microsoft/vcpkg's binary.";
+    homepage = "https://github.com/microsoft/vcpkg-tool";
+    license = licenses.mit;
+    maintainers = with maintainers; [ guekka gracicot ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9a0bf9e70fd..5da96402dfa9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -769,6 +769,8 @@ with pkgs;
 
   sea-orm-cli = callPackage ../development/tools/sea-orm-cli { };
 
+  vcpkg-tool = callPackage ../development/tools/vcpkg-tool { fmt = fmt_10; };
+
   r3ctl = qt5.callPackage ../tools/misc/r3ctl { };
 
   ptouch-print = callPackage ../misc/ptouch-print { };
