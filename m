From: "colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] splatmoji: init at 1.2.0
Date: Sat, 21 Jan 2023 04:30:01 +0000
Message-ID: <211874.patch.25b11158150e@nixpkgs.nixlore.dev>
In-Reply-To: <211874@nixpkgs.nixlore.dev>
References: <211874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211874/commits/25b11158150e64809ed97d8afbea882719fcac63
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

splatmoji is an emoji chooser. it claims support for Gnome, KDE, and i3,
but keyboard-driven desktops is what it's tailored to.

demo: <https://raw.githubusercontent.com/cspeterson/splatmoji/master/splatmoji.gif>

`~/.config/splatmoji/splatmoji.conf` must exist before use, to define how
to interact with the desktop environment. here's my setup for sway:

```
 # ~/.config/splatmoji/splatmoji.conf
 # ensure `xdotool` & others are on PATH (environment.systemPackages) or
 # substitute their store path below
history_file=/home/colin/.local/state/splatmoji/history
history_length=5
paste_command=xdotool key ctrl+v
rofi_command=fuzzel -d -i -w 60
xdotool_command=wtype
xsel_command=xsel -b -i
```

then i use it like this to have it type an emoji to whatever's in focus:
```sh
$ splatmoji type
```
---
 pkgs/applications/misc/splatmoji/default.nix | 62 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/applications/misc/splatmoji/default.nix

diff --git a/pkgs/applications/misc/splatmoji/default.nix b/pkgs/applications/misc/splatmoji/default.nix
new file mode 100644
index 000000000000..cfe95e5ef5f0
--- /dev/null
+++ b/pkgs/applications/misc/splatmoji/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, bash
+, fetchFromGitHub
+, fpm
+, gitUpdater
+, jq
+, pandoc
+, shunit2
+, stdenv
+}:
+
+stdenv.mkDerivation rec {
+  pname = "splatmoji";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "cspeterson";
+    repo = "splatmoji";
+    rev = "v${version}";
+    sha256 = "sha256-fsZ8FhLP3vAalRJWUEi/0fe0DlwAz5zZeRZqAuwgv/U=";
+  };
+
+  nativeBuildInputs = [
+    bash
+    fpm
+    jq
+    pandoc
+    shunit2
+  ];
+
+  postPatch = ''
+    patchShebangs ./build.sh
+    patchShebangs ./test/unit_tests
+  '';
+
+  buildPhase = ''
+    ./build.sh ${version} dir
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    cp -R build/usr/* $out
+
+    patchShebangs $out/bin/splatmoji
+    # splatmoji refers to its lib and data by absolute path
+    sed -i "s:/usr/lib/splatmoji:$out/lib/splatmoji:g" $out/bin/splatmoji
+    sed -i -r "s:/usr/share/+splatmoji:$out/share/splatmoji:g" $out/lib/splatmoji/functions
+  '';
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = with lib; {
+    description = "Quickly look up and input emoji and/or emoticons/kaomoji on your GNU/Linux desktop via pop-up menu";
+    homepage = "https://github.com/cspeterson/splatmoji";
+    changelog = "https://github.com/cspeterson/splatmoji/blob/v${version}/CHANGELOG";
+    license = licenses.mit;
+    maintainers = with maintainers; [ colinsane ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a5d3d46f7f1..78d9a5ca60ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31413,6 +31413,8 @@ with pkgs;
 
   speedread = callPackage ../applications/misc/speedread { };
 
+  splatmoji = callPackage ../applications/misc/splatmoji { };
+
   station = callPackage ../applications/networking/station { };
 
   stochas = callPackage ../applications/audio/stochas { };
