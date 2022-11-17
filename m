From: "Ari Lotter" <arilotter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] asphyxia-core: init at 1.40
Date: Thu, 17 Nov 2022 02:06:48 +0000
Message-ID: <201579.patch.83f00afa2630@nixpkgs.nixlore.dev>
In-Reply-To: <201579@nixpkgs.nixlore.dev>
References: <201579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201579/commits/83f00afa2630a97e7cf762a2048033249743ce2c
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/asphyxia-core/default.nix | 70 ++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/games/asphyxia-core/default.nix

diff --git a/pkgs/games/asphyxia-core/default.nix b/pkgs/games/asphyxia-core/default.nix
new file mode 100644
index 000000000000..010635f78156
--- /dev/null
+++ b/pkgs/games/asphyxia-core/default.nix
@@ -0,0 +1,70 @@
+{ lib, stdenv }:
+
+stdenv.mkDerivation rec {
+  pname = "asphyxia-core";
+  version = "1.40";
+
+  src = fetchurl {
+    url = "https://github.com/asphyxia-core/asphyxia-core.github.io/releases/download/v${version}/asphyxia-core-linux-x64.zip";
+    sha256 = "sha256-YFAXHzxoLuKfflwqYvpifefRE2/KbShuQ0v+0LG7OCg=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+  buildInputs = [ stdenv.cc.cc.lib ];
+
+  sourceRoot = ".";
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv asphyxia-core $out/bin/asphyxia-core
+  '';
+
+  preFixup = ''
+    orig_size=$(stat --printf=%s $out/bin/asphyxia-core)
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/bin/asphyxia-core
+    patchelf --set-rpath ${lib.makeLibraryPath [stdenv.cc.cc]} $out/bin/asphyxia-core
+    chmod +x $out/bin/asphyxia-core
+    new_size=$(stat --printf=%s $out/bin/asphyxia-core)
+    ###### zeit-pkg fixing starts here.
+    # we're replacing plaintext js code that looks like
+    # PAYLOAD_POSITION = '1234                  ' | 0
+    # [...]
+    # PRELUDE_POSITION = '1234                  ' | 0
+    # ^-----20-chars-----^^------22-chars------^
+    # ^-- grep points here
+    #
+    # var_* are as described above
+    # shift_by seems to be safe so long as all patchelf adjustments occur
+    # before any locations pointed to by hardcoded offsets
+
+    var_skip=20
+    var_select=22
+    shift_by=$(expr $new_size - $orig_size)
+
+    function fix_offset {
+      # $1 = name of variable to adjust
+      location=$(grep -obUam1 "$1" $out/bin/asphyxia-core | cut -d: -f1)
+      location=$(expr $location + $var_skip)
+      value=$(dd if=$out/bin/asphyxia-core iflag=count_bytes,skip_bytes skip=$location \
+                 bs=1 count=$var_select status=none)
+      value=$(expr $shift_by + $value)
+      echo -n $value | dd of=$out/bin/asphyxia-core bs=1 seek=$location conv=notrunc
+    }
+    fix_offset PAYLOAD_POSITION
+    fix_offset PRELUDE_POSITION
+  '';
+
+  # this binary is very sensitive to parts of it being moved around / changed in length,
+  # so avoid stripping it.
+  dontStrip = true;
+
+
+  meta = with lib; {
+    description = ''An "e-amuse emulator", for running Konami rhythm games without connecting to the internet.'';
+    homepage = "https://asphyxia-core.github.io/";
+    license = licenses.unfreeRedistributable;
+    platforms = [ "x86_64-linux" ];
+  };
+}
