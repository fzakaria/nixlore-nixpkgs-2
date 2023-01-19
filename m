From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] cups-browsed: init at 2.0b1
Date: Thu, 19 Jan 2023 17:17:52 +0000
Message-ID: <211615.patch.8c6eed63c17c@nixpkgs.nixlore.dev>
In-Reply-To: <211615@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615/commits/8c6eed63c17cd4e1912f365aa14303f3bdca02be
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../printing/cups-browsed/default.nix         | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/applications/printing/cups-browsed/default.nix

diff --git a/pkgs/applications/printing/cups-browsed/default.nix b/pkgs/applications/printing/cups-browsed/default.nix
new file mode 100644
index 000000000000..295f24e13649
--- /dev/null
+++ b/pkgs/applications/printing/cups-browsed/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, pkg-config
+, cups
+, libcupsfilters
+, libppd
+, glib
+, libresolv
+, withAvahi ? true
+, avahi
+, withLDAP ? true
+, openldap
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cups-browsed";
+  version = "2.0b2";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "cups-browsed";
+    rev = version;
+    hash = "sha256-IJMavKZVNmniHNC6XbffoP6UzFD9wgzRAKrdsGsrH4E=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [
+    cups
+    glib
+    libppd
+    libcupsfilters
+  ] ++ lib.optionals withAvahi [ avahi ]
+    ++ lib.optionals withLDAP [ openldap ]
+    ++ lib.optionals stdenv.isDarwin [ libresolv ];
+
+  # From weechat:
+  # Fix '_res_9_init: undefined symbol' error
+  CFLAGS = lib.optionalString stdenv.isDarwin "-DBIND_8_COMPAT=1 -lresolv";
+
+  configureFlags = [ "--with-rcdir=no" ]
+    ++ lib.optionals (!withAvahi) [ "--disable-avahi" ]
+    ++ lib.optionals (!withLDAP) [ "--disable-ldap" ];
+
+  makeFlags = [
+    "CUPS_SERVERBIN=$(out)/lib/cups"
+    "CUPS_DATADIR=$(out)/share/cups"
+    "CUPS_SERVERROOT=$(out)/etc/cups"
+  ];
+
+  meta = with lib; {
+    description = "Helper daemon to browse the network for remote CUPS queues and IPP network printers";
+    homepage = "https://github.com/OpenPrinting/cups-browsed";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ tmarkus ];
+    platforms = platforms.unix;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d78ee756efd3..1ebb97cd7bc5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28789,6 +28789,10 @@ with pkgs;
 
   cuneiform = callPackage ../tools/graphics/cuneiform {};
 
+  cups-browsed = callPackage ../applications/printing/cups-browsed {
+    inherit (darwin) libresolv;
+  };
+
   curseradio = callPackage ../applications/audio/curseradio { };
 
   curtail = callPackage ../applications/graphics/curtail { };
