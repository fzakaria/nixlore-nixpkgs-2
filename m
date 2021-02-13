From: "Erik Zscheile" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zsjed: init at 0.3
Date: Sat, 13 Feb 2021 02:18:22 +0000
Message-ID: <112959.patch.d641dc464fc2@nixpkgs.nixlore.dev>
In-Reply-To: <112959@nixpkgs.nixlore.dev>
References: <112959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112959/commits/d641dc464fc276b91ac838ce9ce252a71486ac33
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

metadata taken from https://github.com/zserik/portage-zscheile/tree/ea553888fff7f9728d60082e224fd808f2a8924d/media-metad/zsjed
---
 pkgs/tools/misc/zsjed/default.nix | 72 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/tools/misc/zsjed/default.nix

diff --git a/pkgs/tools/misc/zsjed/default.nix b/pkgs/tools/misc/zsjed/default.nix
new file mode 100644
index 000000000000..2149ccceb4af
--- /dev/null
+++ b/pkgs/tools/misc/zsjed/default.nix
@@ -0,0 +1,72 @@
+{ coreutils
+, diffutils
+, fetchurl
+, findutils
+, gawk
+, gcc
+, lib
+, makeWrapper
+, stdenv
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zsjed";
+  version = "0.3";
+
+  src = fetchurl {
+    url = "https://ytrizja.de/distfiles/zsjed-${version}.tar.gz";
+    sha256 = "1rcrvrqjsv80ldz7cscqbrf98jb0yd2in97irrzlpask699z5k29";
+  };
+
+  nativeBuildInputs = [
+    diffutils
+    gcc
+    makeWrapper
+  ];
+
+  doCheck = true;
+  enableParallelBuilding = true;
+
+  # doesn't test zsjed-mkls
+  checkPhase = ''
+    runHook preCheck
+
+    dst="$(realpath .)"
+    tmp="$(mktemp -d)"
+    cd "$tmp"
+    touch f1 f2
+    echo f1 > l
+    echo f2 >> l
+    "$dst"/zsjed-clear l
+    echo "a b c d e f g h i j k" > i
+    "$dst"/zsjed-spread i l
+    "$dst"/zsjed-collect j l
+    cmp i j
+    cd "$dst"
+
+    runHook postCheck
+  '';
+
+  # can't reuse the Makefile 'install' target, as it assumes the wrong prefix
+  # zsjed-mkls uses: sort find awk
+  installPhase = ''
+    runHook preInstall
+
+    install -D -t $out/bin zsjed-collect zsjed-clear zsjed-spread zsjed-mkls
+    wrapProgram $out/bin/zsjed-mkls --prefix PATH ":" "${lib.makeBinPath [coreutils findutils gawk]}"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Zscheile data split semi-steganography tool";
+    longDescription = ''
+      zsjed is a data split semi-steganography tool.
+      It splits a file and pastes these parts
+      at the end of many other files, recoverable.
+    '';
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.zseri ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 167a45960570..41f3e0d4d2a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9263,6 +9263,8 @@ in
 
   zsh-autoenv = callPackage ../tools/misc/zsh-autoenv { };
 
+  zsjed = callPackage ../tools/misc/zsjed { };
+
   zsh-autopair = callPackage ../shells/zsh/zsh-autopair { };
 
   zsh-bd = callPackage ../shells/zsh/zsh-bd { };
