From: "Pontus Stenetorp" <pontus@stenetorp.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hare: init at 2022042601
Date: Wed, 27 Apr 2022 04:58:20 +0000
Message-ID: <170569.patch.8fa94a95d013@nixpkgs.nixlore.dev>
In-Reply-To: <170569@nixpkgs.nixlore.dev>
References: <170569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170569/commits/8fa94a95d01384f796a72d49a40fed7d04d1e067
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/hare/hare.nix | 47 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  1 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/compilers/hare/hare.nix

diff --git a/pkgs/development/compilers/hare/hare.nix b/pkgs/development/compilers/hare/hare.nix
new file mode 100644
index 000000000000..08942397c40c
--- /dev/null
+++ b/pkgs/development/compilers/hare/hare.nix
@@ -0,0 +1,47 @@
+{ binutils-unwrapped, fetchFromSourcehut, git, harec, lib, makeWrapper, openssh
+, qbe, scdoc, stdenv, }:
+
+stdenv.mkDerivation rec {
+  pname = "hare";
+  version = "unstable-2022-04-28";
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = pname;
+    rev = "340e7867667a533abb173582f40016e544369e71";
+    sha256 = "19aaj6z69qz8mlfdar7gjnbrgf2ja9ckmhjnhp5nl17c73ddfpfd";
+  };
+
+  preConfigure = ''
+    cp config.example.mk config.mk
+  '';
+  makeFlags = [ "PREFIX=$(out)" "LOCALSRCDIR=$(out)/local/src/hare" ];
+
+  # Default cache location is user home, not writeable at Nix build time.
+  preBuild = ''
+    export HARECACHE="$NIX_BUILD_TOP"
+  '';
+  strictDeps = true;
+  buildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ harec scdoc qbe ];
+
+  doCheck = true;
+
+  # Git and OpenSSH could be made optional, only needed for `hare release`.
+  postInstall = ''
+    wrapProgram $out/bin/hare --prefix PATH : ${
+      lib.makeBinPath [ binutils-unwrapped git harec openssh qbe ]
+    }
+  '';
+
+  meta = with lib; {
+    homepage = "https://harelang.org";
+    description =
+      "Systems programming language designed to be simple, stable, and robust";
+    maintainers = with maintainers; [ ninjin ];
+    # Compiler is gpl3Only and standard library mpl20
+    license = with licenses; [ gpl3Only mpl20 ];
+    # Linux aarch64 and riscv64 supported too, but maintainer unable to support.
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f3ff195cf60..7410c1aab021 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13487,6 +13487,7 @@ with pkgs;
 
   qbe = callPackage ../development/compilers/qbe { };
 
+  hare = callPackage ../development/compilers/hare/hare.nix { };
   harec = callPackage ../development/compilers/hare/harec.nix { };
 
   rasm = callPackage ../development/compilers/rasm { };
