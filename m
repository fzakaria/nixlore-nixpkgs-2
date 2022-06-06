From: "Jakob Neufeld" <jakob.n.neufeld@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dt-shell-color-scripts: init at 1.0.0
Date: Mon, 06 Jun 2022 10:53:22 +0000
Message-ID: <176537.patch.1938439de116@nixpkgs.nixlore.dev>
In-Reply-To: <176537@nixpkgs.nixlore.dev>
References: <176537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176537/commits/1938439de11621045082306b14fc9fbad04fd06e
X-GitHub-Login: jakobneufeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/dt-shell-color-scripts/default.nix   | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/tools/misc/dt-shell-color-scripts/default.nix

diff --git a/pkgs/tools/misc/dt-shell-color-scripts/default.nix b/pkgs/tools/misc/dt-shell-color-scripts/default.nix
new file mode 100644
index 000000000000..9877971ca0ff
--- /dev/null
+++ b/pkgs/tools/misc/dt-shell-color-scripts/default.nix
@@ -0,0 +1,40 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, runtimeShell
+, bash
+, makeWrapper
+}:
+  stdenv.mkDerivation {
+    pname = "dt-shell-color-scripts";
+    version = "unstable-2022-02-22";
+    src = fetchFromGitLab {
+      owner = "dwt1";
+      repo = "shell-color-scripts";
+      rev = "fcd013ea2e1ff80e01adbcea9d0eaf9c73db94c0";
+      sha256 = "sha256-bd3NBf99rCiADUKQb6fzCBDaKBmYaZHcO4qokm/39do=";
+    };
+
+   # buildInputs = [ runtimeShell ];
+    nativeBuildInputs = [ makeWrapper ];
+    installPhase = ''
+      patchShebangs ./colorscript.sh
+      patchShebangs ./colorscripts
+      mkdir -p $out/bin
+      mkdir -p $out/opt/shell-color-scripts/
+      cp -r colorscripts $out/opt/shell-color-scripts/colorscripts
+      chmod +x colorscript.sh
+      cp colorscript.sh $out/bin/colorscript
+      substituteInPlace $out/bin/colorscript \
+          --replace "/opt/shell-color-scripts/colorscripts" "$out/opt/shell-color-scripts/colorscripts"
+      wrapProgram $out/bin/colorscript \
+        --prefix PATH : ${lib.makeBinPath [ runtimeShell ]}
+    '';
+
+    meta = with lib; {
+      description = "A collection of shell color scripts collected by dt (Derek Taylor)";
+      homepage = "https://gitlab.com/dwt1/shell-color-scripts";
+      license = with licenses; [ mit ];
+      maintainers = with maintainers; [ drzoidberg ];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ce6d217dd35..55841487a4b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10225,6 +10225,8 @@ with pkgs;
 
   shelldap = callPackage ../tools/misc/shelldap { };
 
+  dt-shell-color-scripts = callPackage ../tools/misc/dt-shell-color-scripts { };
+
   shellspec = callPackage ../tools/misc/shellspec { };
 
   schema2ldif = callPackage ../tools/text/schema2ldif { };
