From: "vulcoes" <alan.gr993@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] add ufetch-nixos package
Date: Wed, 24 Jun 2020 17:59:30 +0000
Message-ID: <91428.patch.bbb7bf311fe2@nixpkgs.nixlore.dev>
In-Reply-To: <91428@nixpkgs.nixlore.dev>
References: <91428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91428/commits/bbb7bf311fe26dcf957922ef71c332128d0d9850
X-GitHub-Login: vulcoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ufetch-nixos/LICENSE      |  6 ++
 pkgs/tools/misc/ufetch-nixos/default.nix  | 22 +++++++
 pkgs/tools/misc/ufetch-nixos/ufetch-nixos | 75 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 4 files changed, 105 insertions(+)
 create mode 100644 pkgs/tools/misc/ufetch-nixos/LICENSE
 create mode 100644 pkgs/tools/misc/ufetch-nixos/default.nix
 create mode 100755 pkgs/tools/misc/ufetch-nixos/ufetch-nixos

diff --git a/pkgs/tools/misc/ufetch-nixos/LICENSE b/pkgs/tools/misc/ufetch-nixos/LICENSE
new file mode 100644
index 000000000000..24af50787ffd
--- /dev/null
+++ b/pkgs/tools/misc/ufetch-nixos/LICENSE
@@ -0,0 +1,6 @@
+Copyright (c) 2018, 2019 Joe Schillinger <me@schil.li> 
+
+Permission to use, copy, modify, and distribute this software for any purpose with or without fee is hereby granted, provided that the above copyright notice and this permission notice appear in all copies. 
+
+THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
+
diff --git a/pkgs/tools/misc/ufetch-nixos/default.nix b/pkgs/tools/misc/ufetch-nixos/default.nix
new file mode 100644
index 000000000000..2ac7a58214c5
--- /dev/null
+++ b/pkgs/tools/misc/ufetch-nixos/default.nix
@@ -0,0 +1,22 @@
+{ stdenv }:
+
+stdenv.mkDerivation rec {
+  name = "ufetch-nixos";
+  src = ./ufetch-nixos;
+
+  phases = "installPhase";
+
+  installPhase = ''
+    mkdir -p $out
+    cp ${src} $out
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Tiny system info for Unix-like operating systems.";
+    homepage = "https://gitlab.com/jschx/-/blob/master/ufetch-nixos";
+    license = licenses.isc;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ vulcoes ];
+  };
+}
+
diff --git a/pkgs/tools/misc/ufetch-nixos/ufetch-nixos b/pkgs/tools/misc/ufetch-nixos/ufetch-nixos
new file mode 100755
index 000000000000..311906263c5f
--- /dev/null
+++ b/pkgs/tools/misc/ufetch-nixos/ufetch-nixos
@@ -0,0 +1,75 @@
+#!/usr/bin/env bash
+#
+# ufetch-nixos - tiny system info for nixos
+
+## INFO
+
+# user is already defined
+host="$(hostname)"
+os="$(nixos-version)"
+kernel="$(uname -sr)"
+uptime="$(uptime | awk -F, '{sub(".*up ",x,$1);print $1}' | sed -e 's/^[ \t]*//')"
+packages="$(ls -d -1 /nix/store/*/ | wc -l)"
+shell="$(basename "$SHELL")"
+
+## UI DETECTION
+
+if [ -n "${DE}" ]; then
+	ui="${DE}"
+	uitype='DE'
+elif [ -n "${WM}" ]; then
+	ui="${WM}"
+	uitype='WM'
+elif [ -n "${XDG_CURRENT_DESKTOP}" ]; then
+	ui="${XDG_CURRENT_DESKTOP}"
+	uitype='DE'
+elif [ -n "${DESKTOP_SESSION}" ]; then
+	ui="${DESKTOP_SESSION}"
+	uitype='DE'
+elif [ -f "${HOME}/.xinitrc" ]; then
+	ui="$(tail -n 1 "${HOME}/.xinitrc" | cut -d ' ' -f 2)"
+	uitype='WM'
+elif [ -f "${HOME}/.xsession" ]; then
+	ui="$(tail -n 1 "${HOME}/.xsession" | cut -d ' ' -f 2)"
+	uitype='WM'
+else
+	ui='unknown'
+	uitype='UI'
+fi
+
+## DEFINE COLORS
+
+# probably don't change these
+if [ -x "$(command -v tput)" ]; then
+	bold="$(tput bold)"
+	black="$(tput setaf 0)"
+	red="$(tput setaf 1)"
+	green="$(tput setaf 2)"
+	yellow="$(tput setaf 3)"
+	blue="$(tput setaf 4)"
+	magenta="$(tput setaf 5)"
+	cyan="$(tput setaf 6)"
+	white="$(tput setaf 7)"
+	reset="$(tput sgr0)"
+fi
+
+# you can change these
+lc="${reset}${bold}${blue}"         # labels
+nc="${reset}${bold}${blue}"         # user and hostname
+ic="${reset}"                       # info
+c0="${reset}${blue}"                # first color
+c1="${reset}${bold}${blue}"         # second color
+
+## OUTPUT
+
+sed 's/\\/\\\\/g' <<EOF
+
+${c0}    \\   ${c1}\\ //    ${nc}${USER}${ic}@${nc}${host}${reset}
+${c0}   ==\\___${c1}\\/ ${c0}//  ${lc}OS:        ${ic}${os}${reset}
+${c1}     //    \\${c0}//   ${lc}KERNEL:    ${ic}${kernel}${reset}
+${c1}  ==//      ${c0}//==  ${lc}UPTIME:    ${ic}${uptime}${reset}
+${c1}   //${c0}\\${c1}____${c0}//     ${lc}PACKAGES:  ${ic}${packages}${reset}
+${c1}  // ${c0}/\\   ${c1}\\==   ${lc}SHELL:     ${ic}${shell}${reset}
+${c0}    // \\   ${c1}\\    ${lc}${uitype}:        ${ic}${ui}${reset}
+
+EOF
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d21aa51ebf1e..845442a365c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7254,6 +7254,8 @@ in
 
   udptunnel = callPackage ../tools/networking/udptunnel { };
 
+  ufetch-nixos = callPackage = ../tools/misc/ufetch-nixos { };
+
   ufraw = callPackage ../applications/graphics/ufraw {
     stdenv = gcc6Stdenv; # doesn't build with gcc7
   };
