From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] php-pearweb-phars: init at 1.10.19
Date: Mon, 01 Jun 2020 21:25:34 +0000
Message-ID: <89329.patch.0d1ac96f5dc8@nixpkgs.nixlore.dev>
In-Reply-To: <89329@nixpkgs.nixlore.dev>
References: <89329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89329/commits/0d1ac96f5dc82a36dfe6919519ed6403be35158e
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix |  1 +
 .../interpreters/php/pearweb-phars.nix        | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/interpreters/php/pearweb-phars.nix

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 4a96abcf9b69..c8aee2fb9986 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -138,6 +138,7 @@ let
         mkWithExtensions = prevArgs: prevExtensionFunctions: extensions:
           mkBuildEnv prevArgs prevExtensionFunctions { inherit extensions; };
 
+        php-pearweb-phars = (callPackage ./pearweb-phars.nix { });
         pcre' = if (lib.versionAtLeast version "7.3") then pcre2 else pcre;
       in
         stdenv.mkDerivation {
diff --git a/pkgs/development/interpreters/php/pearweb-phars.nix b/pkgs/development/interpreters/php/pearweb-phars.nix
new file mode 100644
index 000000000000..6c0a9647b24f
--- /dev/null
+++ b/pkgs/development/interpreters/php/pearweb-phars.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl}:
+
+stdenv.mkDerivation rec {
+  version = "1.10.19";
+  pname = "php-pearweb-phars";
+
+  src = fetchurl {
+    url = "http://download.pear.php.net/package/pearweb_phars-${version}.tgz";
+    sha256 = "07mhav3vvg7hwkqb7zn4c2yxrl7s4lck15ggz8h7xm9nc85a1vz2";
+  };
+
+  phases = [ "unpackPhase" "installPhase" ];
+
+  installPhase = ''
+    install -Dm0444 install-pear-nozlib.phar $out/install-pear-nozlib.phar
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Separate sub-package just for the .phars, to cut down significantly on the size of the pearweb package";
+    homepage = "https://pear.php.net/package/pearweb_phars";
+    license = licenses.bsd2;
+    maintainers = teams.php.members;
+    platforms = platforms.all;
+  };
+}
