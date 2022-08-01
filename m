From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] rsactftool: init at unstable-2022-07-28
Date: Mon, 01 Aug 2022 11:19:19 +0000
Message-ID: <184550.patch.5a16270c23e9@nixpkgs.nixlore.dev>
In-Reply-To: <184550@nixpkgs.nixlore.dev>
References: <184550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184550/commits/5a16270c23e9505cadf76b1492f8a4290b7519c5
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rsactftool/default.nix | 59 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/tools/security/rsactftool/default.nix

diff --git a/pkgs/tools/security/rsactftool/default.nix b/pkgs/tools/security/rsactftool/default.nix
new file mode 100644
index 000000000000..a9b2acfd2788
--- /dev/null
+++ b/pkgs/tools/security/rsactftool/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, python3
+, sage
+, yafu
+, makeWrapper
+}:
+
+let
+  pythonEnv = python3.withPackages (p: with p; [
+    six
+    sympy
+    cryptography
+    urllib3
+    requests
+    gmpy
+    gmpy2
+    pycryptodome
+    tqdm
+    z3
+    bitarray
+    egcd
+  ]);
+in
+stdenvNoCC.mkDerivation rec {
+  pname = "rsactftool";
+  version = "unstable-2022-07-28";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "ea8736ee3f8796dda14f309553bae24313c8d51c";
+    sha256 = "ca+ijM6jOv19Nh404LdoLfE2szq886dY/L7s566aDDc=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share
+    cp -r $src $out/share/rsactftool
+    makeWrapper ${pythonEnv.interpreter} $out/bin/RsaCtfTool.py \
+      --add-flags $out/share/rsactftool/RsaCtfTool.py \
+      --prefix PATH : ${lib.makeBinPath [ sage yafu ]}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Retreive private key from weak public key and/or uncipher data";
+    homepage = "https://github.com/RsaCtfTool/RsaCtfTool";
+    mainProgram = "RsaCtfTool.py";
+    license = licenses.beerware;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6daf57239ee..4a054f2f494d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4576,6 +4576,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  rsactftool = callPackage ../tools/security/rsactftool { };
+
   rsbep = callPackage ../tools/backup/rsbep { };
 
   rsyslog = callPackage ../tools/system/rsyslog {
