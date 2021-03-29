From: "legendofmiracles" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] giph: Init at 1.1.1
Date: Mon, 29 Mar 2021 18:18:24 +0000
Message-ID: <117960.patch.72597be75156@nixpkgs.nixlore.dev>
In-Reply-To: <117960@nixpkgs.nixlore.dev>
References: <117960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117960/commits/72597be75156a0231ecc51812cef39633abfa451
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  6 +++
 pkgs/applications/video/giph/default.nix | 63 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 3 files changed, 71 insertions(+)
 create mode 100644 pkgs/applications/video/giph/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fc41ce36bc20..4ffd45be296f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5384,6 +5384,12 @@
     githubId = 4158274;
     name = "Michiel Leenaars";
   };
+  legendofmiracles = {
+    email = "legendofmiracles@protonmail.com";
+    github = "legendofmiracles";
+    githubId = 30902201;
+    name = "legendofmiracles";
+  };
   lejonet = {
     email = "daniel@kuehn.se";
     github = "lejonet";
diff --git a/pkgs/applications/video/giph/default.nix b/pkgs/applications/video/giph/default.nix
new file mode 100644
index 000000000000..b7699f0fffc9
--- /dev/null
+++ b/pkgs/applications/video/giph/default.nix
@@ -0,0 +1,63 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, ffmpeg
+, xdotool
+, withSlop ? true
+, slop
+, withNotify ? true
+, libnotify
+, withPgrep ? true
+, procps
+}:
+
+stdenv.mkDerivation rec {
+  pname = "giph";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "phisch";
+    repo = "giph";
+    rev = version;
+    sha256 = "19l46m1f32b3bagzrhaqsfnl5n3wbrmg3sdy6fdss4y1yf6nqayk";
+  };
+
+  postPatch = ''
+    substituteInPlace src/giph \
+      --replace '=(ffmpeg' '=(${ffmpeg}/bin/ffmpeg' \
+      --replace '="$(xdotool' '="$(${xdotool}/bin/xdotool' \
+  '' + lib.optionalString withSlop ''
+      --replace '=(ffmpeg' '=(${ffmpeg}/bin/ffmpeg' \
+  '' + lib.optionalString withNotify ''
+      --replace '=(notify-send' '=(${libnotify}/bin/notify-send' \
+  '' + lib.optionalString withPgrep ''
+      --replace '"$(pgrep' '"$(${procps}/bin/pgrep'
+  '';
+
+  buildInputs = [
+    ffmpeg
+    xdotool
+  ]
+  ++ lib.optional
+    withSlop
+    slop
+  ++ lib.optional
+    withNotify
+    libnotify
+  ++ lib.optional
+    withPgrep
+    procps;
+
+  dontConfigure = true;
+
+  dontBuild = true;
+
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/phisch/giph";
+    description = "Simple gif recorder";
+    license = licenses.mit;
+    maintainers = [ maintainers.legendofmiracles ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6fa4ac304b6a..30346a16a7c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2471,6 +2471,8 @@ in
 
   genromfs = callPackage ../tools/filesystems/genromfs { };
 
+  giph = callPackage ../applications/video/giph/default.nix {};
+
   gh-ost = callPackage ../tools/misc/gh-ost { };
 
   ghidra-bin = callPackage ../tools/security/ghidra { };
