From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irp-transmogrifier: init at 1.2.12
Date: Sun, 20 Aug 2023 02:15:30 +0000
Message-ID: <250285.patch.268779e6133a@nixpkgs.nixlore.dev>
In-Reply-To: <250285@nixpkgs.nixlore.dev>
References: <250285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250285/commits/268779e6133a43c95aad5d9527f37882b9f774bf
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/irp-transmogrifier/default.nix | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/tools/misc/irp-transmogrifier/default.nix

diff --git a/pkgs/tools/misc/irp-transmogrifier/default.nix b/pkgs/tools/misc/irp-transmogrifier/default.nix
new file mode 100644
index 000000000000..3b42f3446032
--- /dev/null
+++ b/pkgs/tools/misc/irp-transmogrifier/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, fetchFromGitHub
+, maven
+, libxslt
+, jre
+, makeWrapper
+}:
+
+maven.buildMavenPackage rec {
+  pname = "irp-transmogrifier";
+  version = "1.2.12";
+
+  src = fetchFromGitHub {
+    owner = "bengtmartensson";
+    repo = "IrpTransmogrifier";
+    rev = "Version-${version}";
+    hash = "sha256-AqIfdoqb/a2eeyxPwfm5P8QdVG1n6h3x+15ZvFX7s2Y=";
+  };
+
+  nativeBuildInputs = [ libxslt jre makeWrapper ];
+
+  mvnHash = "sha256-Pz7T3uzagqjUI/AfzdGX3RorCulrY8ZlVTLyDQhCGDg=";
+  mvnParameters = "-Dmaven.gitcommitid.skip=true -Dgit.commit.id=${src.rev}";
+
+  makeFlags = [
+    "INSTALLDIR=${placeholder "out"}/share/${pname}"
+    "BINLINK=${placeholder "out"}/bin/${pname}"
+    "BROWSELINK=${placeholder "out"}/bin/irpbrowse"
+  ];
+
+  preInstall = ''
+    mkdir -p $out/bin
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/${pname} \
+      --prefix PATH : "${lib.makeBinPath [ jre ]}"
+  '';
+
+  meta = with lib; {
+    description = "Parser for IRP notation protocols, with rendering, code generation, and decoding";
+    homepage = "https://github.com/bengtmartensson/IrpTransmogrifier";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ mrene ];
+    platforms = jre.meta.platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f16be7a34148..8c5d45580cdd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5622,6 +5622,8 @@ with pkgs;
 
   irpf = callPackage ../applications/finance/irpf { };
 
+  irp-transmogrifier = callPackage ../tools/misc/irp-transmogrifier { };
+
   jellycli = callPackage ../applications/audio/jellycli { };
 
   jellyfin = callPackage ../servers/jellyfin {
