From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] Initial attempt with autoPatchelfHook
Date: Sat, 26 Jun 2021 23:33:48 +0000
Message-ID: <128262.patch.12a3c2d98398@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262/commits/12a3c2d98398ddd8191b6b33838d5c666aa41a86
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binary fails at startup with "Process terminated. Couldn't find a valid ICU package installed on the system."
---
 .../networking/aws-client-vpn/default.nix     | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/applications/networking/aws-client-vpn/default.nix

diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
new file mode 100644
index 000000000000..7bc892323cbc
--- /dev/null
+++ b/pkgs/applications/networking/aws-client-vpn/default.nix
@@ -0,0 +1,50 @@
+{ stdenv
+, lib
+, autoPatchelfHook
+, curl
+, dpkg
+, fetchurl
+, kerberos
+, lttng-ust
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  name = "aws-client-vpn-${version}";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://d20adtppz83p9s.cloudfront.net/GTK/${version}/awsvpnclient_amd64.deb";
+    sha256 = "0nxmx83wbzgx648fcw5rqbdzi6v93qkpcnbb6qf1z6zzpg17c4br";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+  ];
+
+  buildInputs = [
+    curl
+    kerberos
+    lttng-ust
+    stdenv.cc.cc.lib
+    zlib
+  ];
+
+  unpackPhase = ''
+    dpkg -x $src .
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    cp -av etc opt/awsvpnclient usr/share $out
+  '';
+
+  meta = with lib; {
+    homepage = https://docs.aws.amazon.com/vpn/latest/clientvpn-user/client-vpn-user-what-is.html;
+    description = "Managed client-based VPN service";
+    license = lib.licenses.unfree;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ mcwitt ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8fd46c1bc14a..859c0ce8377d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1198,6 +1198,8 @@ in
 
   aws-lambda-rie = callPackage ../tools/admin/aws-lambda-runtime-interface-emulator { };
 
+  aws-client-vpn = callPackage ../applications/networking/aws-client-vpn { };
+
   aws-env = callPackage ../tools/admin/aws-env { };
 
   aws-google-auth = python3Packages.callPackage ../tools/admin/aws-google-auth { };
