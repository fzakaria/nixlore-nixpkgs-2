From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] security-wordlists: init at unstable-2020-11-23
Date: Mon, 23 Nov 2020 22:26:28 +0000
Message-ID: <104712.patch.4aa87f083472@nixpkgs.nixlore.dev>
In-Reply-To: <104712@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712/commits/4aa87f0834720cc75fe8e6d6accfaa81125a1650
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pamplemousse <xav.maso@gmail.com>
---
 pkgs/tools/security/wordlists/default.nix   | 70 +++++++++++++++++++++
 pkgs/tools/security/wordlists/dirbuster.nix | 27 ++++++++
 pkgs/tools/security/wordlists/nmap.nix      | 33 ++++++++++
 pkgs/tools/security/wordlists/rockyou.nix   | 36 +++++++++++
 pkgs/tools/security/wordlists/seclists.nix  | 34 ++++++++++
 pkgs/tools/security/wordlists/wfuzz.nix     | 26 ++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 7 files changed, 228 insertions(+)
 create mode 100644 pkgs/tools/security/wordlists/default.nix
 create mode 100644 pkgs/tools/security/wordlists/dirbuster.nix
 create mode 100644 pkgs/tools/security/wordlists/nmap.nix
 create mode 100644 pkgs/tools/security/wordlists/rockyou.nix
 create mode 100644 pkgs/tools/security/wordlists/seclists.nix
 create mode 100644 pkgs/tools/security/wordlists/wfuzz.nix

diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
new file mode 100644
index 000000000000..b2fb19006922
--- /dev/null
+++ b/pkgs/tools/security/wordlists/default.nix
@@ -0,0 +1,70 @@
+{ lib
+, pkgs
+, runtimeShell
+, stdenv
+, tree
+}:
+
+let
+  _wordlistData =
+    [ { name = "dirbuster"; expressionPath = ./dirbuster.nix; }
+      { name = "nmap"; expressionPath = ./nmap.nix; }
+      { name = "rockyou"; expressionPath = ./rockyou.nix; }
+      { name = "seclists"; expressionPath = ./seclists.nix; }
+      { name = "wfuzz"; expressionPath = ./wfuzz.nix; }
+    ];
+
+  scopedWordlists = lib.makeScope pkgs.newScope (self: with self;
+    let _packageWithLinkCommandFrom = acc: datum:
+        let p = callPackage datum.expressionPath {};
+        in acc // { ${datum.name} = p; };
+    in builtins.foldl' _packageWithLinkCommandFrom {} _wordlistData
+  );
+in let
+  # Given an array of wordlist packages,
+  # return an array of bash commands to create symlinks to the files shared by each package.
+  allLinksCommandFor = wordlistPackages:
+    lib.concatStringsSep "\n" (builtins.map (x: "ln -s ${x}/share/${x.passthru.shared} $out/share/${x.passthru.shared}") wordlistPackages);
+
+in let
+  packageConstructor = wordlistPackages:
+    stdenv.mkDerivation rec {
+      pname = "security-wordlists";
+      version = "unstable-2020-11-23";
+
+      dontUnpack = true;
+
+      propagatedBuildInputs = [ tree ];
+
+      installPhase = ''
+        # Create the links to the requested wordlists.
+        mkdir -p $out/share
+
+        ${allLinksCommandFor wordlistPackages}
+
+        # Create a command to show the location of the links.
+        mkdir -p $out/bin
+        cat >> $out/bin/wordlists << __EOF__
+          #!${runtimeShell}
+          ${tree}/bin/tree $out/share
+        __EOF__
+        chmod +x $out/bin/wordlists
+
+        # Create a handy command for easy access to the wordlists.
+        # e.g.: `cat "$(wordlists_path)/rockyou.txt"`, or `ls "$(wordlists_path)/dirbuster"`
+        cat >> $out/bin/wordlists_path << __EOF__
+          #!${runtimeShell}
+          echo $out/share
+        __EOF__
+        chmod +x $out/bin/wordlists_path
+      '';
+
+      meta = with lib; {
+        description = "A collection of wordlists useful for security testing";
+        maintainers = with maintainers; [ pamplemousse ];
+      };
+    };
+in {
+  pkgs = scopedWordlists;
+  withLists = f: packageConstructor (f scopedWordlists);
+}
diff --git a/pkgs/tools/security/wordlists/dirbuster.nix b/pkgs/tools/security/wordlists/dirbuster.nix
new file mode 100644
index 000000000000..a869f1c2b0f2
--- /dev/null
+++ b/pkgs/tools/security/wordlists/dirbuster.nix
@@ -0,0 +1,27 @@
+{ fetchzip
+, lib
+}:
+
+let
+  shared = "dirbuster";
+  version = "1.0-RC1";
+
+in fetchzip rec {
+  name = "DirBuster-${version}";
+
+  url = "mirror://sourceforge/dirbuster/DirBuster%20%28jar%20%2B%20lists%29/${version}/${name}.zip";
+  sha256 = "sha256-nByEKfhJ5TsZjvL4dTcgrSw0kUUPPVQNJOywdlZwiTo=";
+
+  postFetch = ''
+    mkdir -p $out/share/dirbuster
+    unzip -j $downloadedFile ${name}/directory-list-\*.txt -d $out/share/${shared}
+  '';
+
+  passthru = { inherit shared; };
+
+  meta = with lib; {
+    homepage = "https://sourceforge.net/projects/dirbuster/";
+    license = licenses.cc-by-nc-sa-30;
+    maintainers = with maintainers; [ pamplemousse ];
+  };
+}
diff --git a/pkgs/tools/security/wordlists/nmap.nix b/pkgs/tools/security/wordlists/nmap.nix
new file mode 100644
index 000000000000..4b1e24bc6307
--- /dev/null
+++ b/pkgs/tools/security/wordlists/nmap.nix
@@ -0,0 +1,33 @@
+{ fetchFromGitHub
+, lib
+, pkgs
+, stdenv
+}:
+
+let
+  shared = "nmap.lst";
+
+in stdenv.mkDerivation {
+  pname = "nmap";
+  version = "unstable-2020-10-19";
+
+  src = fetchFromGitHub {
+    owner = "nmap";
+    repo = "nmap";
+    rev = "0b49f7f933577a1904f232bfc2d347553ed22860";
+    sha256 = "sha256-rA6cd9K2uX8EfByTJ2u2/48U4SqD9IGs+3CLlfgxHE0=";
+  } + "/nselib/data/passwords.lst";
+
+  dontUnpack = true;
+
+  installPhase = ''
+    install -m 444 -D $src $out/share/${shared}
+  '';
+
+  passthru = { inherit shared; };
+
+  meta = with lib; {
+    inherit (pkgs.nmap.meta) homepage license;
+    maintainers = with maintainers; [ pamplemousse ];
+  };
+}
diff --git a/pkgs/tools/security/wordlists/rockyou.nix b/pkgs/tools/security/wordlists/rockyou.nix
new file mode 100644
index 000000000000..58b94a867385
--- /dev/null
+++ b/pkgs/tools/security/wordlists/rockyou.nix
@@ -0,0 +1,36 @@
+{ fetchFromGitLab
+, lib
+, stdenv
+}:
+
+let
+  shared = "rockyou.txt";
+
+in stdenv.mkDerivation rec {
+  pname = "rockyou";
+  version = "0.3-1kali3";
+
+  src = fetchFromGitLab {
+    group = "kalilinux";
+    owner = "packages";
+    repo = "wordlists";
+    rev = "debian/${version}";
+    sha256 = "sha256-viOd8iKLTiHrPF0azICp/F16JrPUfo4kbcGUPD2/cRs=";
+  } + "/rockyou.txt.gz";
+
+  unpackCmd = ''
+    mkdir src
+    gzip -dc ${src} > src/rockyou.txt
+  '';
+
+  installPhase = ''
+    install -m 444 -D rockyou.txt $out/share/${shared}
+  '';
+
+  passthru = { inherit shared; };
+
+  meta = with lib; {
+    license = "unknown";
+    maintainers = with maintainers; [ pamplemousse ];
+  };
+}
diff --git a/pkgs/tools/security/wordlists/seclists.nix b/pkgs/tools/security/wordlists/seclists.nix
new file mode 100644
index 000000000000..114d0de0a4ae
--- /dev/null
+++ b/pkgs/tools/security/wordlists/seclists.nix
@@ -0,0 +1,34 @@
+{ fetchFromGitHub
+, lib
+, stdenv
+}:
+
+let
+  shared = "SecLists";
+
+in stdenv.mkDerivation rec {
+  pname = "SecLists";
+  version = "unstable-2020-11-11";
+
+  src = fetchFromGitHub {
+    owner = "danielmiessler";
+    repo = pname;
+    rev = "9f4d672e98a837fb1f3d59095df36b63af6987d1";
+    sha256 = "sha256-EoLX4LmftkUZXbwGHLigbgC5bj23UL72k4li42YRzSs=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/SecLists
+    cp -R Discovery Fuzzing IOCs Miscellaneous Passwords Pattern-Matching Payloads Usernames Web-Shells \
+      $out/share/${shared}
+    find $out/share/${shared} -name "*.md" -delete
+  '';
+
+  passthru = { inherit shared; };
+
+  meta = with lib; {
+    homepage = "https://github.com/danielmiessler/SecLists";
+    license = licenses.mit;
+    maintainers = with maintainers; [ pamplemousse ];
+  };
+}
diff --git a/pkgs/tools/security/wordlists/wfuzz.nix b/pkgs/tools/security/wordlists/wfuzz.nix
new file mode 100644
index 000000000000..1d42e91ef98e
--- /dev/null
+++ b/pkgs/tools/security/wordlists/wfuzz.nix
@@ -0,0 +1,26 @@
+{ lib
+, pkgs
+, stdenv
+}:
+
+let
+  shared = "wfuzz";
+
+in stdenv.mkDerivation {
+  pname = "wfuzz";
+  version = pkgs.wfuzz.version;
+
+  src = pkgs.wfuzz.src + "/wordlist";
+
+  installPhase = ''
+    mkdir -p $out/share
+    cp -R "$src/" "$out/share/${shared}"
+  '';
+
+  passthru = { inherit shared; };
+
+  meta = with lib; {
+    inherit (pkgs.wfuzz.meta) license homepage;
+    maintainers = with maintainers; [ pamplemousse ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb892415387f..0d1219989292 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30108,6 +30108,8 @@ in
 
   prow = callPackage ../applications/networking/cluster/prow { };
 
+  security-wordlists = callPackage ../tools/security/wordlists { };
+
   tagref = callPackage ../tools/misc/tagref { };
 
   tellico = libsForQt5.callPackage ../applications/misc/tellico { };
