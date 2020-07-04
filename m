From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sponsorblock-mpv-script: init at 2020-06-21
Date: Sat, 04 Jul 2020 12:19:45 +0000
Message-ID: <92266.patch.a3915507ed7f@nixpkgs.nixlore.dev>
In-Reply-To: <92266@nixpkgs.nixlore.dev>
References: <92266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92266/commits/a3915507ed7f70c7ebacc8c62c8f3b85b6652e8c
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/mpv/scripts/sponsorblock.nix        | 49 +++++++++++++++++++
 .../video/mpv/scripts/sponsorblock.patch      | 20 ++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 70 insertions(+)
 create mode 100644 pkgs/applications/video/mpv/scripts/sponsorblock.nix
 create mode 100644 pkgs/applications/video/mpv/scripts/sponsorblock.patch

diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock.nix b/pkgs/applications/video/mpv/scripts/sponsorblock.nix
new file mode 100644
index 000000000000..8519ddf5e830
--- /dev/null
+++ b/pkgs/applications/video/mpv/scripts/sponsorblock.nix
@@ -0,0 +1,49 @@
+{ stdenv, fetchgit, python3 }:
+
+stdenv.mkDerivation {
+  pname = "sponsorblock-mpv-script";
+  version = "2020-06-21";
+
+  src = fetchgit {
+    url = "https://github.com/po5/mpv_sponsorblock";
+    rev = "2548e6c5f503f6d5ed38bb27923696abde601d6d";
+    sha256 = "1iiqaka8wabham3aramiriviiisxyvd8raf7lhs84ni8wccccjj9";
+  };
+
+  dontBuild = true;
+
+  buildInputs = [ python3 ];
+
+  # The sponsorblock Python script tries to download the sponsor database into
+  # '~/.local/share/sponsorblock' (set in postPatch), this patch makes it create
+  # the directory before downloading.
+  patches = [ ./sponsorblock.patch ];
+
+  # Load python script from Nix store instead of the home directory.
+  # Save database and user ID in "~/.local/share/sponsorblock".
+  postPatch = ''
+    substituteInPlace sponsorblock.lua \
+      --replace 'scripts_dir, "sponsorblock_shared/sponsorblock.py"' \
+        "\"$out/share/mpv/scripts\", \"sponsorblock_shared/sponsorblock.py\"" \
+      --replace 'scripts_dir, "sponsorblock_shared/sponsorblock.txt"' \
+        'os.getenv("HOME"), ".local/share/sponsorblock/sponsorblock.txt"' \
+      --replace 'scripts_dir, "sponsorblock_shared/sponsorblock.db"' \
+        'os.getenv("HOME"), ".local/share/sponsorblock/sponsorblock.db"'
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/mpv/scripts
+    cp -r . $out/share/mpv/scripts
+    rm -f $out/share/mpv/scripts/README.md
+  '';
+
+  # Needed by mpv wrapper
+  passthru.scriptName = "sponsorblock.lua";
+
+  meta = with stdenv.lib; {
+    description = "A fully-featured port of SponsorBlock for mpv";
+    homepage = "https://github.com/po5/mpv_sponsorblock";
+    platforms = platforms.darwin ++ platforms.linux;
+    maintainers = with maintainers; [ samuelgrf ];
+  };
+}
diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock.patch b/pkgs/applications/video/mpv/scripts/sponsorblock.patch
new file mode 100644
index 000000000000..b33f76ee1a89
--- /dev/null
+++ b/pkgs/applications/video/mpv/scripts/sponsorblock.patch
@@ -0,0 +1,20 @@
+diff --git a/sponsorblock_shared/sponsorblock.py b/sponsorblock_shared/sponsorblock.py
+index 94de853..0ab27f6 100644
+--- a/sponsorblock_shared/sponsorblock.py
++++ b/sponsorblock_shared/sponsorblock.py
+@@ -6,6 +6,7 @@ import string
+ import json
+ import sys
+ import os
++from pathlib import Path
+ 
+ if sys.argv[1] in ["submit", "stats", "username"]:
+     if not sys.argv[8]:
+@@ -72,6 +73,7 @@ elif sys.argv[1] == "ranges":
+     print(":".join(times))
+ elif sys.argv[1] == "update":
+     try:
++        Path(str(Path.home()) + "/.local/share/sponsorblock").mkdir(parents=True, exist_ok=True)
+         urllib.request.urlretrieve(sys.argv[3] + "/database.db", sys.argv[2] + ".tmp")
+         os.replace(sys.argv[2] + ".tmp", sys.argv[2])
+     except PermissionError:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 462989e6fc69..de606a51c4b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21185,6 +21185,7 @@ in
     convert = callPackage ../applications/video/mpv/scripts/convert.nix {};
     mpris = callPackage ../applications/video/mpv/scripts/mpris.nix {};
     simple-mpv-webui = callPackage ../applications/video/mpv/scripts/simple-mpv-webui.nix {};
+    sponsorblock = callPackage ../applications/video/mpv/scripts/sponsorblock.nix {};
   };
 
   mrpeach = callPackage ../applications/audio/pd-plugins/mrpeach { };
