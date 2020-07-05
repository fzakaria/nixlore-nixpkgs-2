From: "Adam Sandberg Ericsson" <adam@sandbergericsson.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bash-bd: init at 1.02
Date: Sun, 05 Jul 2020 11:52:38 +0000
Message-ID: <92325.patch.1c3580eb58ab@nixpkgs.nixlore.dev>
In-Reply-To: <92325@nixpkgs.nixlore.dev>
References: <92325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92325/commits/1c3580eb58ab5b1ce5bde9ef252fe3cabc107ebf
X-GitHub-Login: adamse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/bash-bd/default.nix | 31 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/shells/bash/bash-bd/default.nix

diff --git a/pkgs/shells/bash/bash-bd/default.nix b/pkgs/shells/bash/bash-bd/default.nix
new file mode 100644
index 000000000000..ce778b053564
--- /dev/null
+++ b/pkgs/shells/bash/bash-bd/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation {
+  pname = "bash-bd";
+  version = "1.02";
+
+  src = fetchFromGitHub {
+    owner = "vigneshwaranr";
+    repo = "bd";
+    rev = "c497fe7d85ec13e75c087a0fc64e67eeb4a24b0c";
+    sha256 = "09hrnl3cik9b1saz9awf96havdlxlgd7gyqil9dzl7ml2xl7hrc1";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/bin $out/etc/bash_completion.d
+    cp {$src,$out/etc}/bash_completion.d/bd
+    cp {$src,$out/bin}/bd
+  '';
+
+  meta = {
+    description = "Quickly go back to a specific parent directory in bash instead of typing `cd ../../..` redundantly";
+    homepage = "https://github.com/vigneshwaranr/bd";
+    license = stdenv.lib.licenses.mit;
+
+    platforms = stdenv.lib.platforms.unix;
+    maintainers = [ stdenv.lib.maintainers.adamse ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 474b10792528..f727de5837b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8009,6 +8009,8 @@ in
 
   bash-completion = callPackage ../shells/bash/bash-completion { };
 
+  bash-bd = callPackage ../shells/bash/bash-bd { };
+
   gradle-completion = callPackage ../shells/zsh/gradle-completion { };
 
   nix-bash-completions = callPackage ../shells/bash/nix-bash-completions { };
