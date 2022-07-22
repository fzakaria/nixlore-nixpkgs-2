From: "Ethin Probst" <harlydavidsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] alire: init at 1.3-dev
Date: Fri, 22 Jul 2022 03:28:34 +0000
Message-ID: <182418.patch.44e3c568b64a@nixpkgs.nixlore.dev>
In-Reply-To: <182418@nixpkgs.nixlore.dev>
References: <182418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182418/commits/44e3c568b64a081c1ed30294ff675bad3d06bff6
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethin Probst <harlydavidsen@gmail.com>
---
 pkgs/development/tools/alire/default.nix | 32 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/tools/alire/default.nix

diff --git a/pkgs/development/tools/alire/default.nix b/pkgs/development/tools/alire/default.nix
new file mode 100644
index 000000000000..404eb6f8aacc
--- /dev/null
+++ b/pkgs/development/tools/alire/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, lib, fetchFromGitHub, gnat, gprbuild }:
+
+stdenv.mkDerivation {
+  pname = "alire";
+  version = "1.3-dev";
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
+    gprbuild -j0 -P alr_env
+  '';
+
+  installPhase = ''
+    gprinstall --mode=usage -P alr_env -p -r --prefix=$out
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/alire-project/alire";
+    description = "ALIRE: Ada LIbrary REpository.";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ ethindp ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d9a2ab1bec3..29c4ad0f4fe5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -222,6 +222,8 @@ with pkgs;
 
   align = callPackage ../tools/text/align { };
 
+  alire = callPackage ../development/tools/alire { };
+
   althttpd = callPackage ../servers/althttpd { };
 
   anders = callPackage ../applications/science/logic/anders { };
