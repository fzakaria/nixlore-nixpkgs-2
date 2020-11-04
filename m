From: =?utf-8?q?Jaume_Delcl=C3=B2s_Coll?= <cosarara@cosarara.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dosemu2: init at git 2020-11-04
Date: Wed, 04 Nov 2020 19:30:42 +0000
Message-ID: <102819.patch.d303f5a28716@nixpkgs.nixlore.dev>
In-Reply-To: <102819@nixpkgs.nixlore.dev>
References: <102819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102819/commits/d303f5a28716e5067594c69663cdd4fd7724e68b
X-GitHub-Login: cosarara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/dosemu2/default.nix | 73 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/misc/emulators/dosemu2/default.nix

diff --git a/pkgs/misc/emulators/dosemu2/default.nix b/pkgs/misc/emulators/dosemu2/default.nix
new file mode 100644
index 000000000000..de6fe512ef05
--- /dev/null
+++ b/pkgs/misc/emulators/dosemu2/default.nix
@@ -0,0 +1,73 @@
+{ stdenv, fetchFromGitHub, fetchurl,
+bison, flex, SDL2, udev, libslirp, json_c, autoconf, automake,
+pkg-config, libbsd, hexdump, slang, xorg, readline, libao,
+gpm, munt, libieee1284 }:
+stdenv.mkDerivation {
+  name = "dosemu2";
+  srcs = [
+    (fetchFromGitHub {
+      owner = "dosemu2";
+      repo = "dosemu2";
+      rev = "7d2ee11c2111394b73a6b18b5b9404474f000ef6";
+      sha256 = "1sapq4mhzj6frpn95fs1ndi0za4w7spidl2y9p27pshpfs2xc4im";
+    })
+    (fetchurl {
+      url = "mirror://sourceforge/dosemu/dosemu-freedos-1.0-bin.tgz";
+      sha256 = "1izbq2lvbbggay52n21qpz949sv8y9i60ik4zmhih7k13dm30308";
+    })
+  ];
+
+  buildInputs = [
+    bison flex SDL2 udev libslirp json_c
+    autoconf automake pkg-config libbsd hexdump
+    slang xorg.mkfontdir readline libao gpm munt
+    libieee1284
+  ];
+
+  configureFlags = [
+    "--disable-fdpp"
+    "--with-fdtarball=dosemu-freedos-1.0-bin.tgz"
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    read -a arr <<< "$srcs"
+    dosemu2="''${arr[0]}"
+    freedostar="''${arr[1]}"
+    unpackFile "$dosemu2"
+    sourceRoot="source"
+
+    if [ "${dontMakeSourcesWritable:-0}" != 1 ]; then
+      chmod -R u+w -- "$sourceRoot"
+    fi
+
+    cp "$freedostar" "$sourceRoot/$(stripHash $freedostar)"
+
+    runHook postUnpack
+  '';
+
+  postUnpack = ''
+        sed -i -e "s|DATE=.*|DATE='Mon, 2 Nov 2020 15:49:15 +0300'|" "$sourceRoot/git-rev.sh"
+        sed -i -e "s:^}$:  prefix $prefix\n&:g" "$sourceRoot/compiletime-settings"
+  '';
+
+  preConfigure = ''
+        ./autogen.sh
+  '';
+
+  installPhase = ''
+        if [ -n "$prefix" ]; then
+          mkdir -p "$prefix";
+        fi;
+        make SHELL="$(which bash)" PREFIX="$prefix" install
+
+  '';
+
+  meta = with stdenv.lib; {
+    description = "DOS emulator for linux";
+    homepage = "http://dosemu2.github.io/dosemu2/";
+    license = licenses.gpl2Only;
+    maintainers = [ "Jaume Delclòs Coll <jaume@delclos.com>" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a49f4672533..b202859bd876 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27126,6 +27126,8 @@ in
 
   dosbox = callPackage ../misc/emulators/dosbox { };
 
+  dosemu2 = callPackage ../misc/emulators/dosemu2 { };
+
   emu2 = callPackage ../misc/emulators/emu2 { };
 
   dpkg = callPackage ../tools/package-management/dpkg { };
