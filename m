From: "Max Hille" <mh@lambdasoup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave: support permanent cmd args
Date: Thu, 11 Mar 2021 16:09:29 +0000
Message-ID: <115961.patch.b84dccc9fe14@nixpkgs.nixlore.dev>
In-Reply-To: <115961@nixpkgs.nixlore.dev>
References: <115961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115961/commits/b84dccc9fe14d12d20fa33dc7f111221cfa725ce
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/brave/default.nix       |  1 +
 .../networking/browsers/brave/user-flags.patch  | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/brave/user-flags.patch

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index 7d5b437b0acd..9e8fdec21746 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -91,6 +91,7 @@ in
 stdenv.mkDerivation rec {
   pname = "brave";
   version = "1.26.67";
+  patches = [ ./user-flags.patch ];
 
   src = fetchurl {
     url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
diff --git a/pkgs/applications/networking/browsers/brave/user-flags.patch b/pkgs/applications/networking/browsers/brave/user-flags.patch
new file mode 100644
index 000000000000..1f63ed1845e8
--- /dev/null
+++ b/pkgs/applications/networking/browsers/brave/user-flags.patch
@@ -0,0 +1,17 @@
+diff --git a/opt/brave.com/brave/brave-browser b/opt/brave.com/brave/brave-browser
+index 21bac37..a3b7234 100755
+--- a/opt/brave.com/brave/brave-browser
++++ b/opt/brave.com/brave/brave-browser
+@@ -45,4 +45,11 @@ exec < /dev/null
+ exec > >(exec cat)
+ exec 2> >(exec cat >&2)
+
+-"$HERE/brave" "$@" || true
++# Allow to set permanent command line flags
++XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
++BRAVE_USER_FLAGS_FILE="$XDG_CONFIG_HOME/brave-flags.conf"
++if [[ -f $BRAVE_USER_FLAGS_FILE ]]; then
++        USER_FLAGS="$(cat $BRAVE_USER_FLAGS_FILE | sed 's/#.*//')"
++fi
++
++$HERE/brave $@ $USER_FLAGS || true
