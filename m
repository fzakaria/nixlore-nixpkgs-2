From: "Ethin Probst" <harlydavidsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alire: init at 1.3-dev
Date: Thu, 28 Jul 2022 19:51:21 +0000
Message-ID: <183469.patch.b536bee475b2@nixpkgs.nixlore.dev>
In-Reply-To: <183469@nixpkgs.nixlore.dev>
References: <183469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183469/commits/b536bee475b26e34503436b02d26128804c5911c
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/alire/default.nix | 36 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/tools/alire/default.nix

diff --git a/pkgs/development/tools/alire/default.nix b/pkgs/development/tools/alire/default.nix
new file mode 100644
index 000000000000..5a97b2a9a8f2
--- /dev/null
+++ b/pkgs/development/tools/alire/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, lib, fetchFromGitHub, gnat, gprbuild }:
+
+stdenv.mkDerivation {
+  pname = "alire";
+  version = "1.3-dev-2022-06-24";
+  src = fetchFromGitHub {
+    owner = "alire-project";
+    repo = "alire";
+    rev = "8f44a810";
+    hash = "sha256-kYntEMeVPo1+gRI+Q/6qfSyICXNf8yLT+LcbuyeRu/E=";
+    fetchSubmodules = true;
+  };
+
+  OS = if stdenv.isDarwin then "macOS" else null;
+
+  nativeBuildInputs = [ gnat gprbuild ];
+
+  buildPhase = ''
+    runHook preBuild
+    gprbuild -j0 -P alr_env
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    gprinstall --mode=usage -P alr_env -p -r --prefix=$out
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/alire-project/alire";
+    description = "Ada LIbrary REpository";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ ethindp ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06213f3ca4aa..391938bdbc2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -222,6 +222,8 @@ with pkgs;
 
   align = callPackage ../tools/text/align { };
 
+  alire = callPackage ../development/tools/alire { };
+
   althttpd = callPackage ../servers/althttpd { };
 
   anders = callPackage ../applications/science/logic/anders { };
