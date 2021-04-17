From: =?utf-8?q?Patryk_Nied=C5=BAwiedzi=C5=84ski?= <pniedzwiedzinski19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fosspay: init at unstable-2020-12-02
Date: Sat, 17 Apr 2021 21:22:39 +0000
Message-ID: <119750.patch.62703e9f44ef@nixpkgs.nixlore.dev>
In-Reply-To: <119750@nixpkgs.nixlore.dev>
References: <119750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119750/commits/62703e9f44efd47bd1afb89292a7e13a5cbd437b
X-GitHub-Login: pniedzwiedzinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/fosspay/default.nix | 51 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/servers/fosspay/default.nix

diff --git a/pkgs/servers/fosspay/default.nix b/pkgs/servers/fosspay/default.nix
new file mode 100644
index 000000000000..69dbbed200c9
--- /dev/null
+++ b/pkgs/servers/fosspay/default.nix
@@ -0,0 +1,51 @@
+{ stdenv, lib, writeText, python3, fetchFromSourcehut, conf ? null }:
+let
+  py3 = python3.withPackages(ps: with ps; [
+    stripe
+    flask
+    jinja2
+    flask_login
+    psycopg2
+    bcrypt
+    sqlalchemy-utils
+    pystache
+    gunicorn
+  ]);
+
+in stdenv.mkDerivation {
+  pname = "fosspay";
+  version = "unstable-2020-12-02";
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "fosspay";
+    rev = "3b957a1b964f1d741876e5efe187d0c4cbb9443e";
+    sha256 = "0bgdqiasb7jvpmg0p7c4hs97f05iq8w1k1cdgxwl1rx5dg9brn5v";
+  };
+
+  postPatch = lib.optionalString (conf != null) ''
+    sed -i s:config.ini:${conf}:g cronjob.py
+    sed -i s:config.ini:${conf}:g fosspay/config.py
+  '';
+
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share
+    [ -f config.ini ] || cp config.ini.example config.ini
+    cp -r * $out/share
+    cat > $out/bin/fosspay << EOF
+    #!/bin/sh
+    cd $out/share
+    ${py3}/bin/python3 $out/share/app.py
+    EOF
+    chmod +x $out/bin/fosspay
+    cp ${py3}/bin/gunicorn $out/bin/gunicorn
+  '';
+
+  meta = with lib; {
+    description = "Donation collection for FOSS groups and individuals.";
+    homepage = "https://git.sr.ht/~sircmpwn/fosspay";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ pniedzwiedzinski ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95ea8405c499..76e1d211b875 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -527,6 +527,8 @@ in
 
   fetchgx = callPackage ../build-support/fetchgx { };
 
+  fosspay = callPackage ../servers/fosspay { };
+
   resolveMirrorURLs = {url}: fetchurl {
     showURLs = true;
     inherit url;
