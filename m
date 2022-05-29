From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authentik: init at 2022.5.3
Date: Sun, 29 May 2022 22:46:17 +0000
Message-ID: <175370.patch.728530acef75@nixpkgs.nixlore.dev>
In-Reply-To: <175370@nixpkgs.nixlore.dev>
References: <175370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175370/commits/728530acef754e990da04ffb863db1ee09f47c4f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/authentik/default.nix | 110 +++++++++++++++++++++++++++++
 pkgs/servers/authentik/proxy.nix   |   8 +++
 pkgs/top-level/all-packages.nix    |   2 +
 3 files changed, 120 insertions(+)
 create mode 100644 pkgs/servers/authentik/default.nix
 create mode 100644 pkgs/servers/authentik/proxy.nix

diff --git a/pkgs/servers/authentik/default.nix b/pkgs/servers/authentik/default.nix
new file mode 100644
index 000000000000..9aac6985997a
--- /dev/null
+++ b/pkgs/servers/authentik/default.nix
@@ -0,0 +1,110 @@
+{ lib
+, callPackage
+, fetchFromGitHub
+, python310
+}:
+
+let
+  py = python310.override {
+    packageOverrides = self: super: {
+      # Incompatible with aioredis 2
+      aioredis = super.aioredis.overridePythonAttrs (oldAttrs: rec {
+        version = "1.3.1";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "0fi7jd5hlx8cnv1m97kv9hc4ih4l8v15wzkqwsp73is4n0qazy0m";
+        };
+      });
+    };
+  };
+in
+
+py.pkgs.buildPythonPackage rec {
+  pname = "authentik";
+  version = "2022.5.3";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "goauthentik";
+    repo = "authentik";
+    rev = "version/${version}";
+    sha256 = "sha256-tdsWybTpDmAC2tJ2hmYCJ0auHsLpfZZ5lVoGeuGGfGg=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "psycopg2-binary" "psycopg2"
+
+    substituteInPlace lifecycle/ak \
+      --replace "python -m manage" "${placeholder "out"}/bin/manage.py"
+    patchShebangs lifecycle/ak
+  '';
+
+  nativeBuildInputs = with py.pkgs; [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = with py.pkgs; [
+    celery
+    channels
+    channels-redis
+    codespell
+    colorama
+    dacite
+    deepmerge
+    defusedxml
+    django
+    django-filter
+    django-guardian
+    django-model-utils
+    django-otp
+    django-prometheus
+    django-redis
+    djangorestframework
+    djangorestframework-guardian
+    docker
+    drf-spectacular
+    duo-client
+    facebook-sdk
+    flower
+    geoip2
+    gunicorn
+    kubernetes
+    ldap3
+    lxml
+    packaging
+    paramiko
+    psycopg2
+    pycryptodome
+    pyjwt
+    pyyaml
+    requests-oauthlib
+    sentry-sdk
+    service-identity
+    structlog
+    swagger-spec-validator
+    twisted
+    ua-parser
+    urllib3
+    uvicorn
+    webauthn
+    wsproto
+    xmlsec
+  ] /*++ urllib3.optional-dependencies.secure*/; # FIXME
+
+  postInstall = ''
+    cp -r lifecycle $out/${py.sitePackages}
+    cp manage.py $out/bin/
+  '';
+
+  pythonImportsCheck = [ "authentik" ];
+
+  passthru.proxy = callPackage ./proxy.nix { };
+
+  meta = with lib; {
+    description = "The authentication glue you need";
+    homepage = "https://github.com/goauthentik/authentik";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/servers/authentik/proxy.nix b/pkgs/servers/authentik/proxy.nix
new file mode 100644
index 000000000000..e4907852cfee
--- /dev/null
+++ b/pkgs/servers/authentik/proxy.nix
@@ -0,0 +1,8 @@
+{ buildGo118Module, authentik }:
+
+buildGo118Module {
+  pname = "authentik-proxy";
+  inherit (authentik) version src meta;
+
+  vendorSha256 = "sha256-iCl+grE+utsjh98z22d4u/jIhSLJKVWI5BLGsRmWWxw=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 899a1823ed86..2acf0cd1b908 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21598,6 +21598,8 @@ with pkgs;
   atlassian-crowd = callPackage ../servers/atlassian/crowd.nix { };
   atlassian-jira = callPackage ../servers/atlassian/jira.nix { };
 
+  authentik = callPackage ../servers/authentik { };
+
   cadvisor = callPackage ../servers/monitoring/cadvisor { };
 
   cassandra_2_1 = callPackage ../servers/nosql/cassandra/2.1.nix {
