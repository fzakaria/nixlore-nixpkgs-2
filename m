From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] onlyoffice-documentserver-bin: init at 6.4.0
Date: Tue, 21 Sep 2021 16:19:30 +0000
Message-ID: <138818.patch.ada7d7535cf4@nixpkgs.nixlore.dev>
In-Reply-To: <138818@nixpkgs.nixlore.dev>
References: <138818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138818/commits/ada7d7535cf4d1a3396202d98e912ffd9ba25426
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../onlyoffice-documentserver/default.nix     | 111 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 113 insertions(+)
 create mode 100644 pkgs/servers/onlyoffice-documentserver/default.nix

diff --git a/pkgs/servers/onlyoffice-documentserver/default.nix b/pkgs/servers/onlyoffice-documentserver/default.nix
new file mode 100644
index 000000000000..0f5922a3a508
--- /dev/null
+++ b/pkgs/servers/onlyoffice-documentserver/default.nix
@@ -0,0 +1,111 @@
+{ stdenv
+, lib
+, fetchurl
+, autoPatchelfHook
+, dpkg
+, glib
+, nodejs
+}:
+
+stdenv.mkDerivation rec {
+  pname = "onlyoffice-documentserver";
+  version = "6.4.0";
+  src = fetchurl {
+    url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${version}/onlyoffice-documentserver_amd64.deb";
+    sha256 = "0yq7z73wvlfw01pxk637nxq73j145q00mxs6niddr4jv0hr24sad";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+  ];
+
+  buildInputs = [
+    glib
+    nodejs
+  ];
+
+  unpackPhase = ''
+    dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner
+  '';
+
+  # docservice is a node program packaged using zeit/pkg.
+  # thus, it contains hardcoded offsets.
+  # patchelf shifts these locations when it expands headers.
+
+  # this could probably be generalised into allowing any program packaged
+  # with zeit/pkg to be run on nixos.
+
+  preFixup = let
+    libPath = lib.makeLibraryPath [stdenv.cc.cc];
+  in ''
+    orig_size=$(stat --printf=%s $out/bin/docservice)
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/bin/docservice
+    patchelf --set-rpath ${libPath} $out/bin/docservice
+    chmod +x $out/bin/docservice
+    new_size=$(stat --printf=%s $out/bin/docservice)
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
+    var_skip=20
+    var_select=22
+    shift_by=$(expr $new_size - $orig_size)
+    function fix_offset {
+      # $1 = name of variable to adjust
+      location=$(grep -obUam1 "$1" $out/bin/docservice | cut -d: -f1)
+      location=$(expr $location + $var_skip)
+      value=$(dd if=$out/bin/docservice iflag=count_bytes,skip_bytes skip=$location \
+                 bs=1 count=$var_select status=none)
+      value=$(expr $shift_by + $value)
+      echo -n $value | dd of=$out/bin/docservice bs=1 seek=$location conv=notrunc
+    }
+    fix_offset PAYLOAD_POSITION
+    fix_offset PRELUDE_POSITION
+  '';
+
+  dontStrip = true;
+  dontPatchELF = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib $out/etc
+
+    find -L var/www/onlyoffice/documentserver/server -mindepth 1 -type f -executable \
+      -exec cp -d {} "$out/bin" \;
+
+    find -L var/www/onlyoffice/documentserver/server -mindepth 1 -type f -name "*.so*" \
+      -exec cp -d {} "$out/lib" \;
+
+    substitute etc/onlyoffice/documentserver/production-linux.json $out/etc/production-linux.json \
+      --replace "/var/www/onlyoffice/documentserver/dictionaries" "$out/dictionaries" \
+      --replace "/var/lib/onlyoffice/documentserver/App_Data" "/var/lib/onlyoffice/documentserver/App_Data" \
+      --replace "/var/www/onlyoffice/documentserver/core-fonts" "$out/core-fonts" \
+      --replace "/var/lib/onlyoffice/documentserver/App_Data/docbuilder/AllFonts.js" "/var/lib/onlyoffice/App_Data/docbuilder/AllFonts.js" \
+      --replace "/var/www/onlyoffice/documentserver/server/FileConverter/bin/docbuilder" "$out/bin/docbuilder" \
+      --replace "/var/www/onlyoffice/documentserver/server/FileConverter/bin/x2t" "$out/bin/x2t" \
+      --replace "/var/www/onlyoffice/documentserver/sdkjs-plugins" "$out/sdkjs-plugins" \
+      --replace "/etc/onlyoffice/documentserver/log4js/production.json" "$out/etc/log4js-production.json"
+    cp etc/onlyoffice/documentserver/log4js/production.json $out/etc/log4js-production.json
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Online office suite comprising viewers and editors for texts, spreadsheets and presentations, enabling collaborative editing in real time";
+    homepage = "https://www.onlyoffice.com/";
+    downloadPage = "https://github.com/ONLYOFFICE/DocumentServer/releases";
+    changelog = "https://raw.githubusercontent.com/ONLYOFFICE/DocumentServer/master/CHANGELOG.md";
+    platforms = [ "x86_64-linux" ];
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 615bf750169f..b1465d027845 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8584,6 +8584,8 @@ with pkgs;
 
   onlykey = callPackage ../tools/security/onlykey { node_webkit = nwjs; };
 
+  onlyoffice-documentserver = callPackage ../servers/onlyoffice-documentserver { };
+
   openapi-generator-cli = callPackage ../tools/networking/openapi-generator-cli { jre = pkgs.jre_headless; };
   openapi-generator-cli-unstable = callPackage ../tools/networking/openapi-generator-cli/unstable.nix { jre = pkgs.jre_headless; };
 
