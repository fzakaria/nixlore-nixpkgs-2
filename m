From: "tilcreator" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mwptools: init at 5.080.712
Date: Fri, 01 Apr 2022 19:37:52 +0000
Message-ID: <166862.patch.2cf143105528@nixpkgs.nixlore.dev>
In-Reply-To: <166862@nixpkgs.nixlore.dev>
References: <166862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166862/commits/2cf1431055286768fcf7c40dd1e6d294e026ab54
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mwptools/change_default_config.patch      |  13 +
 .../science/robotics/mwptools/default.nix     | 157 +++++
 .../science/robotics/mwptools/deps.nix        | 603 ++++++++++++++++++
 .../robotics/mwptools/fix_gmodule_paths.patch |  65 ++
 .../mwptools/meson_replace_lib_paths.patch    |  13 +
 .../robotics/mwptools/replace_shebangs.patch  |  10 +
 .../robotics/mwptools/use_prebuild_go.patch   |  21 +
 pkgs/top-level/all-packages.nix               |   2 +
 8 files changed, 884 insertions(+)
 create mode 100644 pkgs/applications/science/robotics/mwptools/change_default_config.patch
 create mode 100644 pkgs/applications/science/robotics/mwptools/default.nix
 create mode 100644 pkgs/applications/science/robotics/mwptools/deps.nix
 create mode 100644 pkgs/applications/science/robotics/mwptools/fix_gmodule_paths.patch
 create mode 100644 pkgs/applications/science/robotics/mwptools/meson_replace_lib_paths.patch
 create mode 100644 pkgs/applications/science/robotics/mwptools/replace_shebangs.patch
 create mode 100644 pkgs/applications/science/robotics/mwptools/use_prebuild_go.patch

diff --git a/pkgs/applications/science/robotics/mwptools/change_default_config.patch b/pkgs/applications/science/robotics/mwptools/change_default_config.patch
new file mode 100644
index 000000000000..faafcdc517d2
--- /dev/null
+++ b/pkgs/applications/science/robotics/mwptools/change_default_config.patch
@@ -0,0 +1,13 @@
+diff --git a/src/mwp/org.mwptools.planner.gschema.xml b/src/mwp/org.mwptools.planner.gschema.xml
+index 3854256c..ea5761ba 100644
+--- a/src/mwp/org.mwptools.planner.gschema.xml
++++ b/src/mwp/org.mwptools.planner.gschema.xml
+@@ -354,7 +354,7 @@
+         <choice value='speechd'/>
+         <choice value='flite'/>
+       </choices>
+-      <default>"espeak"</default>
++      <default>"@SPEECH_API@"</default>
+       <summary>API for speech synthesis</summary>
+       <description>espeak, speechd, flite. Only change this if you know you have the required development files at build time</description>
+     </key>
diff --git a/pkgs/applications/science/robotics/mwptools/default.nix b/pkgs/applications/science/robotics/mwptools/default.nix
new file mode 100644
index 000000000000..74d98dcf38c2
--- /dev/null
+++ b/pkgs/applications/science/robotics/mwptools/default.nix
@@ -0,0 +1,157 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, buildGoModule
+, meson
+, gcc
+, vala
+, gtk4
+, clutter
+, libchamplain
+, gdl
+, pkg-config
+, cmake
+, libgudev
+, go
+, libxml2
+, libsoup
+, vte
+, mosquitto
+, paho-mqtt-c
+, espeak
+, espeak-classic
+, speechd
+, flite
+, ninja
+, git
+, ncurses
+, bash-completion
+, openlibm
+, bash
+, wrapGAppsHook
+, bluez
+, cairo
+, pango
+, gnuplot
+, ruby
+, gst_all_1
+, unzip
+, inav-blackbox-tools
+, python3Packages
+, useFlite ? true
+, useSpeechd ? false
+, useEspeak ? false
+, useEspeak-classic ? false
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mwptools";
+  version = "5.080.712";
+
+  src = fetchFromGitHub {
+    owner = "stronnag";
+    repo = pname;
+    rev = version;
+    leaveDotGit = true;
+    sha256 = "1ncx7zfnw0idzsipbxgbbl3a8mkmxpdwqkzliw9wlhyx0ygha4sg";
+  };
+
+  mwp-plot-elevations = buildGoModule {
+    name = "mwp-plot-elevations";
+    src = src + "/src/mwp-plot-elevations";
+    goDeps = ./deps.nix;
+    vendorSha256 = "sha256-BOWtnjl5oEFHO7RgUEHFXyCrr47HKbe8gBsWzNKnG88=";
+  } + "/bin/mwp-plot-elevations";
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    gcc
+    pkg-config
+    cmake
+    go
+    git
+    bash
+    wrapGAppsHook
+  ];
+  buildInputs = [
+    vala
+    gtk4
+    clutter
+    libchamplain
+    gdl
+    libgudev
+    libxml2
+    libsoup
+    vte
+    mosquitto
+    paho-mqtt-c
+    ncurses
+    bash-completion
+    openlibm
+    bluez
+    cairo
+    pango
+    gnuplot
+    ruby
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
+    unzip
+    inav-blackbox-tools
+    python3Packages.pymavlink
+  ] ++ lib.optionals useEspeak-classic [
+    espeak-classic
+  ] ++ lib.optionals useEspeak [
+    espeak
+  ] ++ lib.optionals useSpeechd [
+    speechd
+  ] ++ lib.optionals useFlite [
+    flite
+  ];
+
+  patches = [
+    ./meson_replace_lib_paths.patch
+    ./use_prebuild_go.patch
+    ./replace_shebangs.patch
+    ./change_default_config.patch
+    ./fix_gmodule_paths.patch
+  ];
+  postPatch = ''
+    substituteInPlace meson/post_install.sh \
+      --replace '@BASH@' '${bash}/bin/bash'
+    substituteInPlace src/mwp/meson.build \
+      --replace '@LIB_PATHS@' "${builtins.concatStringsSep ", " (
+          builtins.map (libary: "'${libary}/lib'") (nativeBuildInputs ++ buildInputs)
+        )}"
+    substituteInPlace src/mwp/speech_wrapper.c \
+      ${if useEspeak-classic then "--replace '@ESPEAK_LIB@' '${espeak-classic}/lib'" else ""} \
+      ${if useEspeak then "--replace '@ESPEAK_NG_LIB@' '${espeak}/lib'" else ""} \
+      ${if useSpeechd then "--replace '@SPEECHD_LIB@' '${speechd}/lib'" else ""} \
+      ${if useFlite then "--replace '@FLITE_LIB@' '${flite}/lib'" else ""}
+    substituteInPlace src/mwp/org.mwptools.planner.gschema.xml \
+      --replace '@SPEECH_API@' ${
+        if useFlite then "flite" else
+        if useSpeechd then "speechd" else
+        if useEspeak then "espeak-ng" else
+        if useEspeak-classic then "espeak" else ""
+      }
+  '';
+
+  postInstall = ''
+    cp ${mwp-plot-elevations} $out/bin/
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "$out/bin:${lib.makeBinPath buildInputs}"
+    )
+  '';
+
+  meta = with lib; {
+    description = "ground station, mission planner and tools for inav and multiwii-nav";
+    homepage = "https://github.com/stronnag/mwptools";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ tilcreator ];
+  };
+}
diff --git a/pkgs/applications/science/robotics/mwptools/deps.nix b/pkgs/applications/science/robotics/mwptools/deps.nix
new file mode 100644
index 000000000000..e9b70a9e6b04
--- /dev/null
+++ b/pkgs/applications/science/robotics/mwptools/deps.nix
@@ -0,0 +1,603 @@
+# file generated from go.mod using vgo2nix (https://github.com/nix-community/vgo2nix)
+[
+  {
+    goPackagePath = "fyne.io/fyne";
+    fetch = {
+      type = "git";
+      url = "https://github.com/fyne-io/fyne";
+      rev = "v1.4.3";
+      sha256 = "044k9s0nz09kxgwcppqv6yzkh7wyzapp3b57lvx56sg5n91jq031";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/Kodeworks/golang-image-ico";
+    fetch = {
+      type = "git";
+      url = "https://github.com/Kodeworks/golang-image-ico";
+      rev = "73f0f4cfade9";
+      sha256 = "0zfcvpf6pdqismq9j8nvismln1dbz2i22d7c00a2ygjxldbmnd3k";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/Masterminds/goutils";
+    fetch = {
+      type = "git";
+      url = "https://github.com/Masterminds/goutils";
+      rev = "v1.1.0";
+      sha256 = "180px47gj936qyk5bkv5mbbgiil9abdjq6kwkf7sq70vyi9mcfiq";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/Masterminds/semver";
+    fetch = {
+      type = "git";
+      url = "https://github.com/Masterminds/semver";
+      rev = "v1.5.0";
+      sha256 = "1i169xscsxsh8lsw8bz2apnsqixld37xdnfh36i30xy5wnf0iwfx";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/Masterminds/sprig";
+    fetch = {
+      type = "git";
+      url = "https://github.com/Masterminds/sprig";
+      rev = "v2.22.0";
+      sha256 = "09dzwhj4zh3p6f1jhyic16n4qdnvpamz7hyk9fycpm4b1jfq63gd";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/akavel/rsrc";
+    fetch = {
+      type = "git";
+      url = "https://github.com/akavel/rsrc";
+      rev = "v0.8.0";
+      sha256 = "0kq4c5rf5qrlkgd0jwlh1wih8r9194ddnmvzcn2ki6s55w000gi7";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/beevik/etree";
+    fetch = {
+      type = "git";
+      url = "https://github.com/beevik/etree";
+      rev = "v1.1.0";
+      sha256 = "12dqgh8swrnk8c1bwqmq4mgd65rj4waxgb02filkm3f52vyxryxn";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/bmizerany/perks";
+    fetch = {
+      type = "git";
+      url = "https://github.com/bmizerany/perks";
+      rev = "d9a9656a3a4b";
+      sha256 = "0f39b3zfm1zd6xcvlm6szgss026qs84n2j9y5bnb3zxzdkxb9w9n";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/davecgh/go-spew";
+    fetch = {
+      type = "git";
+      url = "https://github.com/davecgh/go-spew";
+      rev = "v1.1.1";
+      sha256 = "0hka6hmyvp701adzag2g26cxdj47g21x6jz4sc6jjz1mn59d474y";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/deet/simpleline";
+    fetch = {
+      type = "git";
+      url = "https://github.com/deet/simpleline";
+      rev = "9d297ff784a2";
+      sha256 = "134vsk279l7l9bxha4lqvsma768p6vnlb5534bp3ls7pcf9n2v87";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/eclipse/paho.mqtt.golang";
+    fetch = {
+      type = "git";
+      url = "https://github.com/eclipse/paho.mqtt.golang";
+      rev = "v1.3.1";
+      sha256 = "1m0ayv4jhan6vf27dcz7fzgw2izk7m7q7awnnb1a8xddcyipvx4g";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/fsnotify/fsnotify";
+    fetch = {
+      type = "git";
+      url = "https://github.com/fsnotify/fsnotify";
+      rev = "v1.4.9";
+      sha256 = "1i1r72knpbfwwql9frn9bqc3nhfc2ai5m6qllcyr6wban62lr40x";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/fyne-io/mobile";
+    fetch = {
+      type = "git";
+      url = "https://github.com/fyne-io/mobile";
+      rev = "v0.1.2";
+      sha256 = "1d8pj1gc7r3vagkjazj7zf46ls2f867smldni4fcwr6jv7l6m9k0";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/go-gl/gl";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-gl/gl";
+      rev = "bf2b1f2f34d7";
+      sha256 = "1viw5b614izmxqrp2l2k23cw3ms8fnbnr4ndfzbgj0j0c6m43087";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/go-gl/glfw/v3.3/glfw";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-gl/glfw";
+      rev = "73d3c3675aa3";
+      sha256 = "1xvqa20np1ij4zlrysw2siw2gcxj4vl29n4ffjjfzz73ssdvb8jp";
+      moduleDir = "v3.3/glfw";
+    };
+  }
+  {
+    goPackagePath = "github.com/godbus/dbus/v5";
+    fetch = {
+      type = "git";
+      url = "https://github.com/godbus/dbus";
+      rev = "v5.0.3";
+      sha256 = "1bkc904073k807yxg6mvqaxrr6ammmhginr9p54jfb55mz3hfw3s";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/goki/freetype";
+    fetch = {
+      type = "git";
+      url = "https://github.com/goki/freetype";
+      rev = "fa8a33aabaff";
+      sha256 = "066ml7p1nv8pw80n3v311vl6m7nyhxlx2j7506jncabq0mkvkjwh";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/google/uuid";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/uuid";
+      rev = "v1.1.1";
+      sha256 = "0hfxcf9frkb57k6q0rdkrmnfs78ms21r1qfk9fhlqga2yh5xg8zb";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/gorilla/websocket";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gorilla/websocket";
+      rev = "v1.4.2";
+      sha256 = "0mkm9w6kjkrlzab5wh8p4qxkc0icqawjbvr01d2nk6ykylrln40s";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/gotk3/gotk3";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gotk3/gotk3";
+      rev = "v0.5.2";
+      sha256 = "1d5b4nrf4fwdwv0w2h7m0jh65fcvm3xmjv3aypylzaa4fg8wi4cc";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/huandu/xstrings";
+    fetch = {
+      type = "git";
+      url = "https://github.com/huandu/xstrings";
+      rev = "v1.3.0";
+      sha256 = "0nvl1miizdrjs8fjxzbl32pvc8ixdpa0crdjy250rhj8wk9lcwpl";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/imdario/mergo";
+    fetch = {
+      type = "git";
+      url = "https://github.com/imdario/mergo";
+      rev = "v0.3.9";
+      sha256 = "042v7bzx575isa4pr868hrlv085qxpg8qi4m04jnkh5vbq4hvs90";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/jackmordaunt/icns";
+    fetch = {
+      type = "git";
+      url = "https://github.com/jackmordaunt/icns";
+      rev = "4f16af745526";
+      sha256 = "0l4l4vaqam3imvs6i89m5fwmp6i68fwxs3n2xvynry38lf31riy1";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/josephspurrier/goversioninfo";
+    fetch = {
+      type = "git";
+      url = "https://github.com/josephspurrier/goversioninfo";
+      rev = "14b0ab84c6ca";
+      sha256 = "10d5xhf0m4w8rlmbds8h7r54xrj3i6zcxjy35675jcbpjby8z1h1";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/kr/pty";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kr/pty";
+      rev = "v1.1.1";
+      sha256 = "0383f0mb9kqjvncqrfpidsf8y6ns5zlrc91c6a74xpyxjwvzl2y6";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/kr/text";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kr/text";
+      rev = "v0.1.0";
+      sha256 = "1gm5bsl01apvc84bw06hasawyqm4q84vx1pm32wr9jnd7a8vjgj1";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/lucasb-eyer/go-colorful";
+    fetch = {
+      type = "git";
+      url = "https://github.com/lucasb-eyer/go-colorful";
+      rev = "v1.0.3";
+      sha256 = "12bgz6dxbb2ki1g3x7fg9ipsjgfkd58fp7cdpv63h4kvlj2n7j69";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/lucor/goinfo";
+    fetch = {
+      type = "git";
+      url = "https://github.com/lucor/goinfo";
+      rev = "526b5363a13a";
+      sha256 = "0pc5ma5jsyslqjdmwgdj2anrwmdlz7g57l6iw0fvfg1n1pw5id81";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/mazznoer/colorgrad";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mazznoer/colorgrad";
+      rev = "v0.7.0";
+      sha256 = "1106y5icnh3m2za5l93wsiqirmarrr121jfhjy12h36wyayyjy0y";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/mazznoer/csscolorparser";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mazznoer/csscolorparser";
+      rev = "34f192096fbd";
+      sha256 = "1vrkqr1ng0kmyz2ra6gry7a4g2jgfmnvfjx0c1306q1c638yasqv";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/mitchellh/copystructure";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mitchellh/copystructure";
+      rev = "v1.0.0";
+      sha256 = "05njg92w1088v4yl0js0zdrpfq6k37i9j14mxkr3p90p5yd9rrrr";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/mitchellh/reflectwalk";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mitchellh/reflectwalk";
+      rev = "v1.0.0";
+      sha256 = "0wzkp0fdx22n8f7y9y37dgmnlrlfsv9zjdb48cbx7rsqsbnny7l0";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/nfnt/resize";
+    fetch = {
+      type = "git";
+      url = "https://github.com/nfnt/resize";
+      rev = "83c6a9932646";
+      sha256 = "005cpiwq28krbjf0zjwpfh63rp4s4is58700idn24fs3g7wdbwya";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/niemeyer/pretty";
+    fetch = {
+      type = "git";
+      url = "https://github.com/niemeyer/pretty";
+      rev = "a10e7caefd8e";
+      sha256 = "1jmazh4xzaa3v6g46hz60q2z7nmqs9l9cxdzmmscn3kbcs2znq4v";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/pkg/errors";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pkg/errors";
+      rev = "v0.9.1";
+      sha256 = "1761pybhc2kqr6v5fm8faj08x9bql8427yqg6vnfv6nhrasx1mwq";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/pmezard/go-difflib";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pmezard/go-difflib";
+      rev = "v1.0.0";
+      sha256 = "0c1cn55m4rypmscgf0rrb88pn58j3ysvc2d0432dp3c6fqg6cnzw";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/spf13/afero";
+    fetch = {
+      type = "git";
+      url = "https://github.com/spf13/afero";
+      rev = "v1.1.2";
+      sha256 = "0miv4faf5ihjfifb1zv6aia6f6ik7h1s4954kcb8n6ixzhx9ck6k";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/spf13/pflag";
+    fetch = {
+      type = "git";
+      url = "https://github.com/spf13/pflag";
+      rev = "v1.0.3";
+      sha256 = "1cj3cjm7d3zk0mf1xdybh0jywkbbw7a6yr3y22x9sis31scprswd";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/srwiley/oksvg";
+    fetch = {
+      type = "git";
+      url = "https://github.com/srwiley/oksvg";
+      rev = "870daf9aa564";
+      sha256 = "1nxk8h9g9gspl3mn26156nsajaba35qi5lc76mndp3k1nnqggr7k";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/srwiley/rasterx";
+    fetch = {
+      type = "git";
+      url = "https://github.com/srwiley/rasterx";
+      rev = "85cb7272f5e9";
+      sha256 = "0dafl8mbqjafarhns9qd2lci0npbv4a8djc7sb0qjnzbmvr2fc17";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/stretchr/objx";
+    fetch = {
+      type = "git";
+      url = "https://github.com/stretchr/objx";
+      rev = "v0.1.0";
+      sha256 = "19ynspzjdynbi85xw06mh8ad5j0qa1vryvxjgvbnyrr8rbm4vd8w";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/stretchr/testify";
+    fetch = {
+      type = "git";
+      url = "https://github.com/stretchr/testify";
+      rev = "v1.6.1";
+      sha256 = "1yhiqqzjvi63pf01rgzx68gqkkvjx03fvl5wk30br5l6s81s090l";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/stronnag/bbl2kml";
+    fetch = {
+      type = "git";
+      url = "https://github.com/stronnag/bbl2kml";
+      rev = "751b12352793";
+      sha256 = "0zz93q66xbbpq5q2m2kyqcng9k5z8pcyiqr2rr2c1gqylbd2ga7l";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/twpayne/go-kml";
+    fetch = {
+      type = "git";
+      url = "https://github.com/twpayne/go-kml";
+      rev = "v1.5.1";
+      sha256 = "16f37202fadhrzv9h40jsddsr86dsiy176gqi83npfsqk50mk3c4";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/twpayne/go-kmz";
+    fetch = {
+      type = "git";
+      url = "https://github.com/twpayne/go-kmz";
+      rev = "165281381e72";
+      sha256 = "0k4230cksppn768plj1g7g0z0ag07s4q4bcyr05ri1y9jl2smnq9";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/twpayne/go-polyline";
+    fetch = {
+      type = "git";
+      url = "https://github.com/twpayne/go-polyline";
+      rev = "v1.0.0";
+      sha256 = "19g6vvrp9wn36nx2grnpspbgwi515vwzrmxaifjkj7235ymk67lf";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/twpayne/go-waypoint";
+    fetch = {
+      type = "git";
+      url = "https://github.com/twpayne/go-waypoint";
+      rev = "b263a7f6e4e8";
+      sha256 = "02pz0zgz06kcrhh8y43pdrfvab45x37kz6j4g77jsi3hpgnsb82d";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "github.com/yuin/goldmark";
+    fetch = {
+      type = "git";
+      url = "https://github.com/yuin/goldmark";
+      rev = "v1.1.25";
+      sha256 = "0cr3mk8pr7vsyisgrvln5ailnnn9xhardcy8mkshybk5c3n1kw5k";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/crypto";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/crypto";
+      rev = "0ec3e9974c59";
+      sha256 = "0jnscan65zhxym4yxnzl2b8rjyvw4b0f57g00fvlygp49z9fdy3d";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/image";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/image";
+      rev = "e162460cd6b5";
+      sha256 = "0ng3jb75ca7gqz6x4dyd4r722zqg7xxj110c3ii9abikc4l8mjc3";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/mod";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/mod";
+      rev = "v0.2.0";
+      sha256 = "1fp6885dclq77mh73v7i54v2b9llpv4di193zc8vmsbbkkc483cl";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/net";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/net";
+      rev = "ff2c4b7c35a0";
+      sha256 = "1v7f36lpcy9wn4lgaz7rqkl58h0fy0wz1i7dwwpa6kp9x4fk0ck8";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/sync";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/sync";
+      rev = "cd5d95a43a6e";
+      sha256 = "1nqkyz2y1qvqcma52ijh02s8aiqmkfb95j08f6zcjhbga3ds6hds";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/sys";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/sys";
+      rev = "cb9d2d5c5666";
+      sha256 = "18b1179cvv3rfn3hhysiqwcn2c15a1kzff74q4494rz69k0j7w4q";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/text";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/text";
+      rev = "v0.3.2";
+      sha256 = "0flv9idw0jm5nm8lx25xqanbkqgfiym6619w575p7nrdh0riqwqh";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/tools";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/tools";
+      rev = "3db5fc6bac03";
+      sha256 = "1d98z7amv093xkshv5103ymmdsrcx52why9p6id7l1z30i19q2fa";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/xerrors";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/xerrors";
+      rev = "9bdfabe68543";
+      sha256 = "1yjfi1bk9xb81lqn85nnm13zz725wazvrx3b50hx19qmwg7a4b0c";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "gopkg.in/check.v1";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/check.v1";
+      rev = "8fa46927fb4f";
+      sha256 = "0fx03x0nx9mjwnqphnx852q9p76qg7cazrachvgr1bj357lplrcw";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "gopkg.in/yaml.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/yaml.v2";
+      rev = "v2.2.8";
+      sha256 = "1inf7svydzscwv9fcjd2rm61a4xjk6jkswknybmns2n58shimapw";
+      moduleDir = "";
+    };
+  }
+  {
+    goPackagePath = "gopkg.in/yaml.v3";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/yaml.v3";
+      rev = "9f266ea9e77c";
+      sha256 = "1bbai3lzb50m0x2vwsdbagrbhvfylj9k1m32hgbqwldqx4p9ay35";
+      moduleDir = "";
+    };
+  }
+]
diff --git a/pkgs/applications/science/robotics/mwptools/fix_gmodule_paths.patch b/pkgs/applications/science/robotics/mwptools/fix_gmodule_paths.patch
new file mode 100644
index 000000000000..cdc45b0efe2d
--- /dev/null
+++ b/pkgs/applications/science/robotics/mwptools/fix_gmodule_paths.patch
@@ -0,0 +1,65 @@
+diff --git a/src/mwp/speech_wrapper.c b/src/mwp/speech_wrapper.c
+index 611fc917..7ab0f151 100644
+--- a/src/mwp/speech_wrapper.c
++++ b/src/mwp/speech_wrapper.c
+@@ -47,14 +47,14 @@ static int ep_init(char *voice)
+ {
+     int res = API_NONE;
+     gchar * modname = NULL;
+-    modname = g_module_build_path(NULL, "espeak");
++    modname = g_module_build_path("@ESPEAK_LIB@", "espeak");
+ 
+     if(modname)
+         handle = g_module_open(modname, G_MODULE_BIND_LAZY);
+     if(handle == NULL)
+     {
+         g_free(modname);
+-        modname = g_module_build_path(NULL, "espeak-ng");
++        modname = g_module_build_path("@ESPEAK_NG_LIB@", "espeak-ng");
+         if(modname)
+             handle = g_module_open(modname, G_MODULE_BIND_LAZY);
+     }
+@@ -111,7 +111,7 @@ static int sd_init(char *voice)
+ {
+     int ret=API_NONE;
+     gchar * modname;
+-    modname = g_module_build_path(NULL, "speechd");
++    modname = g_module_build_path("@SPEECHD_LIB@", "speechd");
+     if(modname)
+     {
+         handle = g_module_open(modname, G_MODULE_BIND_LAZY);
+@@ -207,7 +207,7 @@ static int fl_init(char *vname)
+     }
+ 
+     gchar * modname;
+-    modname = g_module_build_path(NULL, "flite");
++    modname = g_module_build_path("@FLITE_LIB@", "flite");
+     if(modname)
+     {
+         handle = g_module_open(modname, 0);
+@@ -228,14 +228,14 @@ static int fl_init(char *vname)
+                 g_module_symbol(handle, "feat_string", (gpointer *)&fl_fstr);
+                 g_module_symbol(handle, "flite_text_to_speech", (gpointer *)&fl_tts);
+                 GModule *handle2;
+-                modname = g_module_build_path(NULL, "flite_usenglish");
++                modname = g_module_build_path("@FLITE_LIB@", "flite_usenglish");
+                 handle2 = g_module_open(modname, 0);
+                 if(handle2 == NULL)
+                     goto out;
+                 g_module_symbol(handle2, "usenglish_init", (gpointer *)&fl_eng);
+ 
+                 GModule *handle3;
+-                modname = g_module_build_path(NULL, "flite_cmulex");
++                modname = g_module_build_path("@FLITE_LIB@", "flite_cmulex");
+                 handle3 = g_module_open(modname, 0);
+                 if(handle3 == NULL)
+                     goto out;
+@@ -252,7 +252,7 @@ static int fl_init(char *vname)
+                     goto out;
+ 
+                 GModule *handle1;
+-                modname = g_module_build_path(NULL, "flite_cmu_us_slt");
++                modname = g_module_build_path("@FLITE_LIB@", "flite_cmu_us_slt");
+                 handle1 = g_module_open(modname, 0);
+                 if(handle1 == NULL)
+                     goto out;
diff --git a/pkgs/applications/science/robotics/mwptools/meson_replace_lib_paths.patch b/pkgs/applications/science/robotics/mwptools/meson_replace_lib_paths.patch
new file mode 100644
index 000000000000..d46deea24cca
--- /dev/null
+++ b/pkgs/applications/science/robotics/mwptools/meson_replace_lib_paths.patch
@@ -0,0 +1,13 @@
+diff --git a/src/mwp/meson.build b/src/mwp/meson.build
+index d5874c89..f4ebcde6 100644
+--- a/src/mwp/meson.build
++++ b/src/mwp/meson.build
+@@ -38,7 +38,7 @@ mwpdeps = [deps,
+           ]
+ 
+ # for BSD etc.
+-ldirs = ['/usr/lib', '/usr/local/lib']
++ldirs = [@LIB_PATHS@]
+ 
+ mwp_v_args = ['--vapidir', vapi_dir, '--pkg', 'mwpfuncs']
+ mwp_c_args = []
diff --git a/pkgs/applications/science/robotics/mwptools/replace_shebangs.patch b/pkgs/applications/science/robotics/mwptools/replace_shebangs.patch
new file mode 100644
index 000000000000..5b431597a2d6
--- /dev/null
+++ b/pkgs/applications/science/robotics/mwptools/replace_shebangs.patch
@@ -0,0 +1,10 @@
+diff --git a/meson/post_install.sh b/meson/post_install.sh
+index f5ea3891..36d22ae3 100755
+--- a/meson/post_install.sh
++++ b/meson/post_install.sh
+@@ -1,4 +1,4 @@
+-#!/usr/bin/env bash
++#!@BASH@
+ 
+ INSTDIR=${MESON_INSTALL_PREFIX}
+ if [ -n "$DESTDIR" ] ; then
diff --git a/pkgs/applications/science/robotics/mwptools/use_prebuild_go.patch b/pkgs/applications/science/robotics/mwptools/use_prebuild_go.patch
new file mode 100644
index 000000000000..94606243989d
--- /dev/null
+++ b/pkgs/applications/science/robotics/mwptools/use_prebuild_go.patch
@@ -0,0 +1,21 @@
+diff --git a/meson.build b/meson.build
+index 2f219df9..b97e3ae9 100644
+--- a/meson.build
++++ b/meson.build
+@@ -12,7 +12,6 @@ configure_file(
+ subdir('meson')
+ subdir('src/common')
+ subdir('src/mwp')
+-subdir('src/mwp-plot-elevations')
+ subdir('src/fc-cli')
+ subdir('src/qproxy')
+ subdir('src/samples/')
+@@ -46,8 +45,3 @@ executable('flashdl', fdlsrcs, fccommon, dependencies: [ fdldeps ],
+ 
+ subdir('src/bbox-replay')
+ 
+-if gobuild != ''
+-   if gotrim != ''
+-     mpe = custom_target('mwp-plot-elevations', output: 'mwp-plot-elevations', command : [gobuild, '@OUTPUT@', mpe_dir, gotrim], build_by_default: true, input: mpe_deps)
+-   endif
+-endif
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1845bbbb2a9..2361e7f4cce4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27980,6 +27980,8 @@ with pkgs;
   };
   mutt-wizard = callPackage ../tools/misc/mutt-wizard { };
 
+  mwptools = callPackage ../applications/science/robotics/mwptools { };
+
   mwic = callPackage ../applications/misc/mwic {
     pythonPackages = python3Packages;
   };
