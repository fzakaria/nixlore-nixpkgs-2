From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] paperless-ng: delete pkg, add alias to `paperless-ngx`
Date: Mon, 11 Apr 2022 15:18:09 +0000
Message-ID: <168284.patch.3ca573cb7736@nixpkgs.nixlore.dev>
In-Reply-To: <168284@nixpkgs.nixlore.dev>
References: <168284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168284/commits/3ca573cb77365e03fb8bc8e4fb3dfd241277102e
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/paperless-ng/default.nix           | 212 ------------------
 pkgs/top-level/aliases.nix                    |   3 +-
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 2 insertions(+), 215 deletions(-)
 delete mode 100644 pkgs/applications/office/paperless-ng/default.nix

diff --git a/pkgs/applications/office/paperless-ng/default.nix b/pkgs/applications/office/paperless-ng/default.nix
deleted file mode 100644
index ab140f90ceda..000000000000
--- a/pkgs/applications/office/paperless-ng/default.nix
+++ /dev/null
@@ -1,212 +0,0 @@
-{ lib
-, fetchurl
-, fetchpatch
-, nixosTests
-, python3
-, ghostscript
-, imagemagick
-, jbig2enc
-, optipng
-, pngquant
-, qpdf
-, tesseract4
-, unpaper
-, liberation_ttf
-}:
-
-let
-  py = python3.override {
-    packageOverrides = self: super: {
-      django = super.django_3;
-      # Avoid warning in django-q versions > 1.3.4
-      # https://github.com/jonaswinkler/paperless-ng/issues/857
-      # https://github.com/Koed00/django-q/issues/526
-      django-q = super.django-q.overridePythonAttrs (oldAttrs: rec {
-        version = "1.3.4";
-        src = oldAttrs.src.override {
-          inherit version;
-          sha256 = "Uj1U3PG2YVLBtlj5FPAO07UYo0MqnezUiYc4yo274Q8=";
-        };
-      });
-
-      # Incompatible with aioredis 2
-      aioredis = super.aioredis.overridePythonAttrs (oldAttrs: rec {
-        version = "1.3.1";
-        src = oldAttrs.src.override {
-          inherit version;
-          sha256 = "0fi7jd5hlx8cnv1m97kv9hc4ih4l8v15wzkqwsp73is4n0qazy0m";
-        };
-      });
-    };
-  };
-
-  path = lib.makeBinPath [ ghostscript imagemagick jbig2enc optipng pngquant qpdf tesseract4 unpaper ];
-in
-py.pkgs.pythonPackages.buildPythonApplication rec {
-  pname = "paperless-ng";
-  version = "1.5.0";
-
-  src = fetchurl {
-    url = "https://github.com/jonaswinkler/paperless-ng/releases/download/ng-${version}/${pname}-${version}.tar.xz";
-    sha256 = "oVSq0AWksuWC81MF5xiZ6ZbdKKtqqphmL+xIzJLaDMw=";
-  };
-
-  patches = [
-    # Fix the `slow_write_pdf` test:
-    # https://github.com/NixOS/nixpkgs/issues/136626
-    (fetchpatch {
-      url = "https://github.com/paperless-ngx/paperless-ngx/commit/4fbabe43ea12811864e9676b04d82a82b38e799d.patch";
-      sha256 = "sha256-8ULep5aeW3wJAQGy2OEAjFYybELNq1DzCC1uBrZx36I=";
-    })
-  ];
-
-  format = "other";
-
-  # Make bind address configurable
-  postPatch = ''
-    substituteInPlace gunicorn.conf.py --replace "bind = '0.0.0.0:8000'" ""
-  '';
-
-  propagatedBuildInputs = with py.pkgs.pythonPackages; [
-    aioredis
-    arrow
-    asgiref
-    async-timeout
-    attrs
-    autobahn
-    automat
-    blessed
-    certifi
-    cffi
-    channels-redis
-    channels
-    chardet
-    click
-    coloredlogs
-    concurrent-log-handler
-    constantly
-    cryptography
-    daphne
-    dateparser
-    django-cors-headers
-    django-extensions
-    django-filter
-    django-picklefield
-    django-q
-    django
-    djangorestframework
-    filelock
-    fuzzywuzzy
-    gunicorn
-    h11
-    hiredis
-    httptools
-    humanfriendly
-    hyperlink
-    idna
-    imap-tools
-    img2pdf
-    incremental
-    inotify-simple
-    inotifyrecursive
-    joblib
-    langdetect
-    lxml
-    msgpack
-    numpy
-    ocrmypdf
-    pathvalidate
-    pdfminer
-    pikepdf
-    pillow
-    pluggy
-    portalocker
-    psycopg2
-    pyasn1-modules
-    pyasn1
-    pycparser
-    pyopenssl
-    python-dateutil
-    python-dotenv
-    python-gnupg
-    python-Levenshtein
-    python_magic
-    pytz
-    pyyaml
-    redis
-    regex
-    reportlab
-    requests
-    scikit-learn
-    scipy
-    service-identity
-    six
-    sortedcontainers
-    sqlparse
-    threadpoolctl
-    tika
-    tqdm
-    twisted.extras.tls
-    txaio
-    tzlocal
-    urllib3
-    uvicorn
-    uvloop
-    watchdog
-    watchgod
-    wcwidth
-    websockets
-    whitenoise
-    whoosh
-    zope_interface
-  ];
-
-  installPhase = ''
-    mkdir -p $out/lib
-    cp -r . $out/lib/paperless-ng
-    chmod +x $out/lib/paperless-ng/src/manage.py
-    makeWrapper $out/lib/paperless-ng/src/manage.py $out/bin/paperless-ng \
-      --prefix PYTHONPATH : "$PYTHONPATH" \
-      --prefix PATH : "${path}"
-  '';
-
-  checkInputs = with py.pkgs.pythonPackages; [
-    pytest-django
-    pytest-env
-    pytest-sugar
-    pytest-xdist
-    factory_boy
-    pytestCheckHook
-  ];
-
-  pytestFlagsArray = [ "src" ];
-
-  # The tests require:
-  # - PATH with runtime binaries
-  # - A temporary HOME directory for gnupg
-  # - XDG_DATA_DIRS with test-specific fonts
-  preCheck = ''
-    export PATH="${path}:$PATH"
-    export HOME=$(mktemp -d)
-    export XDG_DATA_DIRS="${liberation_ttf}/share:$XDG_DATA_DIRS"
-
-    # Disable unneeded code coverage test
-    substituteInPlace src/setup.cfg \
-      --replace "--cov --cov-report=html" ""
-  '';
-
-  passthru = {
-    # PYTHONPATH of all dependencies used by the package
-    pythonPath = python3.pkgs.makePythonPath propagatedBuildInputs;
-    inherit path;
-
-    tests = { inherit (nixosTests) paperless-ng; };
-  };
-
-  meta = with lib; {
-    description = "A supercharged version of paperless: scan, index, and archive all of your physical documents";
-    homepage = "https://paperless-ng.readthedocs.io/en/latest/";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ earvstedt Flakebi ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 897005fecaeb..ba8063c60ca1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -901,7 +901,8 @@ mapAliases ({
 
   p11_kit = throw "'p11_kit' has been renamed to/replaced by 'p11-kit'"; # Converted to throw 2022-02-22
   packet-cli = metal-cli; # Added 2021-10-25
-  paperless = paperless-ng; # Added 2021-06-06
+  paperless = paperless-ngx; # Added 2021-06-06
+  paperless-ng = paperless-ngx; # Added 2022-04-11
   parity = openethereum; # Added 2020-08-01
   parity-ui = throw "parity-ui was removed because it was broken and unmaintained by upstream"; # Added 2022-01-10
   parquet-cpp = throw "'parquet-cpp' has been renamed to/replaced by 'arrow-cpp'"; # Converted to throw 2022-02-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bea02d6cb3bf..8baf2263cd58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8800,8 +8800,6 @@ with pkgs;
 
   pantheon-tweaks = callPackage ../desktops/pantheon/third-party/pantheon-tweaks { };
 
-  paperless-ng = callPackage ../applications/office/paperless-ng { };
-
   paperless-ngx = callPackage ../applications/office/paperless-ngx { };
 
   paperwork = callPackage ../applications/office/paperwork/paperwork-gtk.nix { };
