From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nvimpager: init at 0.9
Date: Wed, 16 Dec 2020 20:00:46 +0000
Message-ID: <107057.patch.b497ea4e5d08@nixpkgs.nixlore.dev>
In-Reply-To: <107057@nixpkgs.nixlore.dev>
References: <107057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057/commits/b497ea4e5d08549464b62ae221d4f30cd535b6f3
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  6 ++++
 pkgs/tools/misc/nvimpager/default.nix | 50 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 3 files changed, 58 insertions(+)
 create mode 100644 pkgs/tools/misc/nvimpager/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bc1cf0f8b8f8..0c15be16fe1c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4936,6 +4936,12 @@
     githubId = 45168934;
     name = "Louis Blin";
   };
+  lucc = {
+    email = "lucc+nix@posteo.de";
+    github = "lucc";
+    githubId = 1104419;
+    name = "Lucas Hoffmann";
+  };
   ldelelis = {
     email = "ldelelis@est.frba.utn.edu.ar";
     github = "ldelelis";
diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
new file mode 100644
index 000000000000..775b1d472c5a
--- /dev/null
+++ b/pkgs/tools/misc/nvimpager/default.nix
@@ -0,0 +1,50 @@
+{ fetchFromGitHub
+, pkgs
+# Defaults to false until I find out how to provide /dev/tty inside the
+# sandbox.
+, doCheck ? false
+}:
+
+pkgs.stdenv.mkDerivation rec {
+  pname = "nvimpager";
+  version = "0.9";
+
+  src = fetchFromGitHub {
+    owner = "lucc";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1xy5387szfw0bp8dr7d4z33wd4xva7q219rvz8gc0vvv1vsy73va";
+  };
+
+  buildInputs = with pkgs; [
+    ncurses # for tput
+    neovim
+    procps # for nvim_get_proc() which uses ps(1)
+    pandoc
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+  buildFlags = [ "nvimpager.configured" ];
+  preBuild = ''
+    substituteInPlace nvimpager \
+      --replace '/usr/bin/env bash' '${pkgs.bash}/bin/bash' \
+      --replace ':-nvim' ':-${pkgs.neovim}/bin/nvim'
+    '';
+
+  inherit doCheck;
+  checkInputs = with pkgs; [ lua51Packages.busted ];
+  checkPhase = "busted --lpath './?.lua' test";
+
+  meta = with pkgs.stdenv.lib; {
+    description = "Use neovim as pager";
+    longDescription = ''
+      Use neovim as a pager to view manpages, diffs, etc with nvim's syntax
+      highlighting.  Includes a cat mode to print highlighted files to stdout
+      and a ansi esc mode to highlight ansi escape sequences in neovim.
+    '';
+    homepage = "https://github.com/lucc/nvimpager";
+    license = licenses.bsd2;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ lucc ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0c412e5c9bd..e4f761c33355 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6155,6 +6155,8 @@ in
 
   nssmdns = callPackage ../tools/networking/nss-mdns { };
 
+  nvimpgaer = callPackage ../tools/misc/nvimpager { };
+
   nwdiag = with python3Packages; toPythonApplication nwdiag;
 
   nxdomain = python3.pkgs.callPackage ../tools/networking/nxdomain { };
