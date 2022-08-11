From: "Olliroxx" <huegel3141@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerdfonts-unstable: init at 2.2.0-RC
Date: Thu, 11 Aug 2022 12:39:28 +0000
Message-ID: <186099.patch.cbc3d034a1df@nixpkgs.nixlore.dev>
In-Reply-To: <186099@nixpkgs.nixlore.dev>
References: <186099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186099/commits/cbc3d034a1df8f75b4b1ae559b7c778528a39969
X-GitHub-Login: Olliroxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/nerdfonts/default.nix         |  8 +--
 pkgs/data/fonts/nerdfonts/shas-unstable.nix   | 54 +++++++++++++++++++
 pkgs/data/fonts/nerdfonts/update.sh           | 37 ++++++++-----
 .../data/fonts/nerdfonts/version-unstable.nix |  1 +
 pkgs/data/fonts/nerdfonts/version.nix         |  2 +-
 pkgs/top-level/all-packages.nix               |  4 ++
 6 files changed, 89 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/data/fonts/nerdfonts/shas-unstable.nix
 create mode 100644 pkgs/data/fonts/nerdfonts/version-unstable.nix

diff --git a/pkgs/data/fonts/nerdfonts/default.nix b/pkgs/data/fonts/nerdfonts/default.nix
index ceb0cb8b03af..63d4fd9e2738 100644
--- a/pkgs/data/fonts/nerdfonts/default.nix
+++ b/pkgs/data/fonts/nerdfonts/default.nix
@@ -8,12 +8,13 @@
 # Whether to enable Windows font variants, their internal font name is limited
 # to 31 characters
 , enableWindowsFonts ? false
+, unstable ? false
 }:
 
 let
   # both of these files are generated via ./update.sh
-  version = import ./version.nix;
-  fontsShas = import ./shas.nix;
+  version = import (if unstable then ./version-unstable.nix else ./version.nix);
+  fontsShas = import (if unstable then ./shas-unstable.nix else ./shas.nix);
   knownFonts = builtins.attrNames fontsShas;
   selectedFonts = if (fonts == []) then
     knownFonts
@@ -32,7 +33,7 @@ let
     fName:
     fSha:
     (fetchurl {
-      url = "https://github.com/ryanoasis/nerd-fonts/releases/download/v${version}/${fName}.zip";
+      url = "https://github.com/ryanoasis/nerd-fonts/releases/download/${version}/${fName}.zip";
       sha256 = fSha;
     })
   ) selectedFontsShas;
@@ -46,6 +47,7 @@ stdenv.mkDerivation rec {
     unzip
   ];
   sourceRoot = ".";
+  unpackCmd = "unzip -o $curSrc";
   buildPhase = ''
     echo "selected fonts are ${toString selectedFonts}"
     ls *.otf *.ttf
diff --git a/pkgs/data/fonts/nerdfonts/shas-unstable.nix b/pkgs/data/fonts/nerdfonts/shas-unstable.nix
new file mode 100644
index 000000000000..aab5dba4d055
--- /dev/null
+++ b/pkgs/data/fonts/nerdfonts/shas-unstable.nix
@@ -0,0 +1,54 @@
+{
+  "3270" = "04ik8a646aihcf2302nvbyq87pfww7hk9qfbj0nv6853c8a57pv8";
+  "Agave" = "1wxw2gmgaszp3j8pb00q9kcpmfkzpfw41zmy58h8w5wy9a89asig";
+  "AnonymousPro" = "1p64h842zslw829bsmv6wvfsj4i6zv9dsjbdxbk1a70j1nhjfpf2";
+  "Arimo" = "0bl7vw8b1l9dq29c8jbids337v20r9k09vbzmj2rc04kh36saws5";
+  "AurulentSansMono" = "0ksrv9s7fk4bbxk42a39qcxk6yd09356gfing8md32i3lr9rc19c";
+  "BigBlueTerminal" = "0h2147sfy22d1gysy4lq35zbb89yf29naxh7cgmwjj8yrfdgz9lw";
+  "BitstreamVeraSansMono" = "0ppphwpvfagav4h9y323yjp8jid5h6d9d1c6mh0mk3gqczi6hwml";
+  "CascadiaCode" = "18wq33nyw9h5cf2ng50znd64j769isp0hk88hlkmil8ffx9nnpva";
+  "CodeNewRoman" = "0xpfrib76masrrigrs4l3bs6irylkwfcjasz1c698mng7xxnvdhh";
+  "Cousine" = "1bzcl49j6sznw8lrw5zxb6jlj7k2ifi72lcn3srm5wjilhk5zxad";
+  "DaddyTimeMono" = "1cdg5xhzhz5rwr45j0hi5yad5jfwrn3lkcw6fa5lmljxni51q753";
+  "DejaVuSansMono" = "1ncrph48gzskg6c4l1jimkqsxbjgzrf26jq79yd5ahilxd8mwhzr";
+  "DroidSansMono" = "082pmk038cw3qisj9djg1lv9f0lm43dqxwyfq3yzasj4wk2h22ps";
+  "FantasqueSansMono" = "0dyx8rfxfjqgx3v5v996b0s8dn8c12k0qc1wjmqzjbcd54yalahw";
+  "FiraCode" = "0lqbn2sqzblqv82wb9j5gvnmlrm8dv47b1dxh73rpmd7l4dfkjv3";
+  "FiraMono" = "0hf8wayjrvisskc6jwbfn275gpl6dhx8did2ggvghm7b3pz78r9v";
+  "FontPatcher" = "0539g4943whnss9wd8rh1nz3wihi0a97ih4y5dqa3gkdp12kbpv9";
+  "Go-Mono" = "1i6nv0j4lqqdxdifc4z9mhl5dwq1z5fmw1rzndlaa2ka5krdmjvf";
+  "Gohu" = "1qgw3sgb34jh5azf4g72gbgp6031yjrkhqdwriff7cqkhnn4j7rg";
+  "Hack" = "1105yszjksqyq5cf9i4i4hvckf3l0gxkwxxry4rm1ifw4gi2nkwh";
+  "Hasklig" = "1nbri1qwbvb2v99yqlsfq2la35s7nbdf695g59m8n1c021mc6494";
+  "HeavyData" = "07i8k8pl16ghss8s65a7v6kd8ib8hg2d9czaz616ggwrdsvaysx6";
+  "Hermit" = "1v9wsd35ipmq6fsvd7bhfx0dksrv0dbmhwd63mk5ndh2clrp39mz";
+  "iA-Writer" = "0afkb0h9ylsyxa6f3xwhqyr4b44s976facvl8afh9v7pbg59p8f8";
+  "IBMPlexMono" = "0mfzvf22km6hf41s1isncv17my1bkpv8gia4q8f5kzvhwnhkfznl";
+  "Inconsolata" = "0201gd3j9lfbaz0pawpj8sfasc6fj3ls74jhf61gkw379gr24m9a";
+  "InconsolataGo" = "13mv0idaimpnlidip0nmn37q4rhp4qr5i8cj61lsgh5gp1rl5vnf";
+  "InconsolataLGC" = "1lzyc3a00xr76bnlglxrv675dly7nj6gg5fzjnn4yjavhqlkycs2";
+  "Iosevka" = "0lprichrcdl8hjrgckyvh4qa7l6i12qrvp1j9qliwq6g1bqlc0xz";
+  "JetBrainsMono" = "0nvqvs40qx0w83q8sljn0wxfsmdj59gh21yd3bxizw7169l84scs";
+  "Lekton" = "0g3djb6h3zf2zi62jkshjsvhxd7d1xpwikd3qvh517jnnc7lk66w";
+  "LiberationMono" = "0lmxlx9sbblnkw725bdhh6262p2afjkjbyh3lbhdi5xj5pxcwfcg";
+  "Meslo" = "1bnwvxwrakgcg4v7n9p2865rrpfkax4q85j7580pjdb5569jgdfw";
+  "Monofur" = "0f5ffd6lj8y8c0lyyymvy9jpm09z29s8iq5wgvh6xwz1bj6rzv8g";
+  "Monoid" = "1px6andqkpl4sq6i37ll7rdqaq6fii91chh9ww46cbz2bsd7l32j";
+  "Mononoki" = "1mm8ihn1n760f8gh4jn5kgl11rix4ha620nk17cv98s4ypyn3wjc";
+  "MPlus" = "0941aj16jh7w1j031h87wdrbw2ihf8bqf2wkpiplzvn7rqaw3sa5";
+  "NerdFontsSymbolsOnly" = "1vss8iik3j51icrw7wfqibihg1glgfw7wg7lipw2dd3x163p8h3l";
+  "Noto" = "1pcm8qwk6zb0zsqslfqmxisnd85zcs6z73bnhcy775ymy3cv4zcd";
+  "OpenDyslexic" = "1ipfij6j3msi44ll2r9f8byi0sw7hhxkxfripwqqifmbvl2x590a";
+  "Overpass" = "1xz68knxsrzhjvzbp089ncclrlva289dw9w51nwqq3f7nyd5hw7g";
+  "ProFont" = "149cljq3drnczgdj08j48jnnkvgc6ngh9h0cyj63lb164vsgl0sx";
+  "ProggyClean" = "1ynqpgxpw83rgyj51iyyvr5r06jxyn9jxrnix885xs5x6sbas7rk";
+  "RobotoMono" = "1sgl79p9y4i0pwvwkl1wsl45875r770sw734k0d3n2mlzzlh4iw2";
+  "ShareTechMono" = "0hmyxkhf37f8frm81kv3z5zzgxy6b9jlppnvc3kkzn7cdizghh3c";
+  "SourceCodePro" = "125czrkvngbphnmm83fi9s7k127c3f88jsvamarzk2ajvyp4lk2j";
+  "SpaceMono" = "02syy092w4jjqqsfrm3j10ck3kgssp64kqxv6c28a9mvsxm0yci5";
+  "Terminus" = "09l8yh2plwcgsj38d5jjkhir2mbjdv91m8g85x9i1q2l9accpp3h";
+  "Tinos" = "1hxslvllynck5r5dca5mnsww9dgxsgma1wspdvf5wznyjn3iiphj";
+  "Ubuntu" = "1xbzbhy81qk3ggayqd98p7gi71riik4gssbqpvv6cmkjjmjrra1f";
+  "UbuntuMono" = "1zmlp7z5nbgxv1348qvkpvp1i53b6dp5zs6z14rdg5j2pgfyp69h";
+  "VictorMono" = "0x6dwqw76jzwa84saaq1i0b5bv1bar594ibxw9gw7qx6j9vhrash";
+}
diff --git a/pkgs/data/fonts/nerdfonts/update.sh b/pkgs/data/fonts/nerdfonts/update.sh
index b4c4aaa7cf2b..b82d5ce8bf14 100755
--- a/pkgs/data/fonts/nerdfonts/update.sh
+++ b/pkgs/data/fonts/nerdfonts/update.sh
@@ -1,21 +1,32 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -i bash -p nix-prefetch jq
 
-latest_release=$(curl --silent https://api.github.com/repos/ryanoasis/nerd-fonts/releases/latest)
-version=$(jq -r '.tag_name' <<<"$latest_release")
-
 dirname="$(dirname "$0")"
-echo \""${version#v}"\" >"$dirname/version.nix"
+releases=$(curl --silent https://api.github.com/repos/ryanoasis/nerd-fonts/releases)
+
+update () {
+  unstable=$1
+
+  [[ $unstable = true ]] && start="" || start="map(select(.prerelease == false)) | "
+  version=$(jq -r "${start}first | .tag_name" <<<"$releases")
+
+  [[ $unstable = true ]] && fname="-unstable" || fname=""
+
+  echo \""${version}"\" >"$dirname/version${fname}.nix"
+
+  echo Using version "$version"
 
-echo Using version "$version"
+  printf '{\n' > "$dirname/shas${fname}.nix"
 
-printf '{\n' > "$dirname/shas.nix"
+  while
+    read -r name
+    read -r url
+  do
+      printf '  "%s" = "%s";\n' "${name%.*}" "$(nix-prefetch-url "$url")" >>"$dirname/shas${fname}.nix"
+  done < <(jq -r "map(select( .tag_name == \"$version\" )) | first | .assets[] | .name, .browser_download_url" <<<"$releases")
 
-while
-  read -r name
-  read -r url
-do
-    printf '  "%s" = "%s";\n' "${name%.*}" "$(nix-prefetch-url "$url")" >>"$dirname/shas.nix"
-done < <(jq -r '.assets[] | .name, .browser_download_url' <<<"$latest_release")
+  printf '}\n' >> "$dirname/shas${fname}.nix"
+}
 
-printf '}\n' >> "$dirname/shas.nix"
+update false
+update true
diff --git a/pkgs/data/fonts/nerdfonts/version-unstable.nix b/pkgs/data/fonts/nerdfonts/version-unstable.nix
new file mode 100644
index 000000000000..cc49f9c47f02
--- /dev/null
+++ b/pkgs/data/fonts/nerdfonts/version-unstable.nix
@@ -0,0 +1 @@
+"2.2.0-RC"
diff --git a/pkgs/data/fonts/nerdfonts/version.nix b/pkgs/data/fonts/nerdfonts/version.nix
index 8320adbf0258..8ce7de5c7c3e 100644
--- a/pkgs/data/fonts/nerdfonts/version.nix
+++ b/pkgs/data/fonts/nerdfonts/version.nix
@@ -1 +1 @@
-"2.1.0"
+"v2.1.0"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39a56d96e964..6667da5fd756 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8893,6 +8893,10 @@ with pkgs;
 
   nerdfonts = callPackage ../data/fonts/nerdfonts { };
 
+  nerdfonts-unstable = callPackage ../data/fonts/nerdfonts {
+    unstable = true;
+  };
+
   netatalk = callPackage ../tools/filesystems/netatalk { };
 
   netavark = callPackage ../tools/networking/netavark { };
