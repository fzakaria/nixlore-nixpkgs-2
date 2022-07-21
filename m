From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psipred: init at 4.0
Date: Thu, 21 Jul 2022 12:58:05 +0000
Message-ID: <182336.patch.bb4fc0f6a219@nixpkgs.nixlore.dev>
In-Reply-To: <182336@nixpkgs.nixlore.dev>
References: <182336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182336/commits/bb4fc0f6a2195829226f46fd0a4b2bc806b4953f
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/psipred/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/science/biology/psipred/default.nix

diff --git a/pkgs/applications/science/biology/psipred/default.nix b/pkgs/applications/science/biology/psipred/default.nix
new file mode 100644
index 000000000000..64694c057638
--- /dev/null
+++ b/pkgs/applications/science/biology/psipred/default.nix
@@ -0,0 +1,44 @@
+{ lib, stdenv, fetchFromGitHub, blast, tcsh, }:
+
+stdenv.mkDerivation rec {
+  pname = "psipred";
+  version = "4.0";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1frxpnrxkhj968k0w6r4npsn5g0jjd0bx6wmb68yqbqkns1qfrgf";
+  };
+
+  buildInputs = [ blast tcsh ];
+
+  postPatch = ''
+    substituteInPlace ./BLAST+/runpsipredplus \
+      --replace "uniref90filt" "\$SEQUENCE_DATA_BANK" \
+      --replace "/usr/local/bin" "${blast}/bin" \
+      --replace "../bin" "$out/bin" \
+      --replace "../data" "$out/share/psipred/data"
+  '';
+
+  preBuild = ''
+    cd ./src
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm 755 psipred psipass2 chkparse seq2mtx ../BLAST+/runpsipredplus -t $out/bin
+    install -Dm 755 ../data/* -t $out/share/psipred/data
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Protein Secondary Structure Predictor";
+    homepage = "http://bioinf.cs.ucl.ac.uk/psipred";
+    license = licenses.free;
+    maintainers = with maintainers; [ natsukium ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 49772490ff0f..9f8eb92c1da9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33530,6 +33530,8 @@ with pkgs;
 
   prodigal = callPackage ../applications/science/biology/prodigal { };
 
+  psipred = callPackage ../applications/science/biology/psipred { };
+
   quast = callPackage ../applications/science/biology/quast { };
 
   raxml = callPackage ../applications/science/biology/raxml { };
