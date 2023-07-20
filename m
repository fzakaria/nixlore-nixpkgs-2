From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.pydantic: add v1 for backward and adapt call sites
Date: Thu, 20 Jul 2023 20:06:47 +0000
Message-ID: <244564.patch.7b53b834125b@nixpkgs.nixlore.dev>
In-Reply-To: <244564@nixpkgs.nixlore.dev>
References: <244564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244564/commits/7b53b834125b3aea7faeec9e4201e7ceea40b02e
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dbx/default.nix        |   2 +-
 pkgs/applications/misc/nimbo/default.nix      |   2 +-
 pkgs/applications/misc/octoprint/default.nix  |   2 +-
 .../networking/cloudflare-dyndns/default.nix  |   2 +-
 .../networking/p2p/tribler/default.nix        |   2 +-
 pkgs/applications/video/frigate/default.nix   |   2 +-
 .../misc/gnome-extensions-cli/default.nix     |   4 +-
 .../python-modules/aiolivisi/default.nix      |   4 +-
 .../python-modules/aionotion/default.nix      |   4 +-
 .../aioopenexchangerates/default.nix          |   4 +-
 .../python-modules/aiopurpleair/default.nix   |   4 +-
 .../python-modules/aiortm/default.nix         |   4 +-
 .../python-modules/app-model/default.nix      |   4 +-
 .../python-modules/argilla/default.nix        |   4 +-
 .../aws-sam-translator/default.nix            |   4 +-
 .../camel-converter/default.nix               |   4 +-
 .../python-modules/cirq-rigetti/default.nix   |   4 +-
 .../python-modules/confection/default.nix     |   4 +-
 .../python-modules/correctionlib/default.nix  |   4 +-
 .../python-modules/demetriek/default.nix      |   4 +-
 .../dependency-injector/default.nix           |   4 +-
 .../django-two-factor-auth/default.nix        |   4 +-
 .../python-modules/elgato/default.nix         |   4 +-
 .../python-modules/fastapi-mail/default.nix   |   4 +-
 .../python-modules/fastapi/default.nix        |   6 +-
 .../python-modules/gcal-sync/default.nix      |   4 +-
 .../google-nest-sdm/default.nix               |   4 +-
 .../python-modules/huum/default.nix           |   4 +-
 .../hypothesis-auto/default.nix               |   4 +-
 .../python-modules/ical/default.nix           |   4 +-
 .../python-modules/inflect/default.nix        |   4 +-
 .../python-modules/intellifire4py/default.nix |   4 +-
 .../jedi-language-server/default.nix          |   4 +-
 .../python-modules/kanidm/default.nix         |   4 +-
 .../python-modules/labelbox/default.nix       |   4 +-
 .../langchainplus-sdk/default.nix             |   4 +-
 .../python-modules/maison/default.nix         |   4 +-
 .../python-modules/manifest-ml/default.nix    |   4 +-
 .../python-modules/monty/default.nix          |   4 +-
 .../python-modules/napari-npe2/default.nix    |   4 +-
 .../python-modules/napari/default.nix         |   4 +-
 .../python-modules/open-meteo/default.nix     |   4 +-
 .../openapi-schema-pydantic/default.nix       |   4 +-
 .../python-modules/ormar/default.nix          |   4 +-
 .../python-modules/ovoenergy/default.nix      |   4 +-
 .../python-modules/peco/default.nix           |   4 +-
 .../python-modules/psygnal/default.nix        |   4 +-
 .../python-modules/pvo/default.nix            |   4 +-
 .../python-modules/pyaussiebb/default.nix     |   4 +-
 .../python-modules/pycfmodel/default.nix      |   4 +-
 .../python-modules/pydantic-scim/default.nix  |   6 +-
 .../python-modules/pydantic/default.nix       | 141 -----------------
 .../python-modules/pydantic_1/default.nix     | 142 ++++++++++++++++++
 .../python-modules/pyrainbird/default.nix     |   4 +-
 .../python-modules/python-bsblan/default.nix  |   4 +-
 .../python-modules/python-kasa/default.nix    |   4 +-
 .../python-modules/python-opensky/default.nix |   4 +-
 .../python-modules/pytoolconfig/default.nix   |   4 +-
 .../python-modules/pytraccar/default.nix      |   4 +-
 .../python-modules/pytradfri/default.nix      |   4 +-
 .../python-modules/pyunifiprotect/default.nix |   4 +-
 .../python-modules/qcelemental/default.nix    |   4 +-
 .../python-modules/qcengine/default.nix       |   4 +-
 .../python-modules/qcs-api-client/default.nix |   4 +-
 .../python-modules/qdrant-client/default.nix  |   4 +-
 .../python-modules/radios/default.nix         |   4 +-
 .../python-modules/ray/default.nix            |   4 +-
 .../python-modules/rstcheck-core/default.nix  |   4 +-
 .../python-modules/rstcheck/default.nix       |   4 +-
 .../python-modules/sfrbox-api/default.nix     |   4 +-
 .../python-modules/spacy/default.nix          |   4 +-
 .../python-modules/steamship/default.nix      |   4 +-
 .../python-modules/stravalib/default.nix      |   4 +-
 .../strawberry-graphql/default.nix            |   4 +-
 .../python-modules/tailscale/default.nix      |   4 +-
 .../python-modules/thinc/default.nix          |   4 +-
 .../python-modules/transformers/default.nix   |   4 +-
 .../python-modules/typical/default.nix        |   4 +-
 .../python-modules/vehicle/default.nix        |   4 +-
 .../python-modules/versioningit/default.nix   |   4 +-
 .../python-modules/wandb/default.nix          |   4 +-
 .../python-modules/webauthn/default.nix       |   4 +-
 .../python-modules/withings-api/default.nix   |   4 +-
 .../python-modules/xbox-webapi/default.nix    |   4 +-
 .../python-modules/yolink-api/default.nix     |   4 +-
 .../zwave-js-server-python/default.nix        |   4 +-
 .../poetry2nix/overrides/default.nix          |   2 +-
 pkgs/games/grapejuice/default.nix             |   2 +-
 .../servers/apache-airflow/python-package.nix |   4 +-
 pkgs/servers/matrix-synapse/default.nix       |   2 +-
 pkgs/servers/search/khoj/default.nix          |   2 +-
 pkgs/tools/audio/spotdl/default.nix           |   2 +-
 .../inputmethods/input-remapper/default.nix   |   4 +-
 pkgs/tools/misc/copier/default.nix            |   2 +-
 pkgs/tools/misc/remote-exec/default.nix       |   4 +-
 .../networking/dd-agent/integrations-core.nix |   2 +-
 pkgs/tools/networking/wtfis/default.nix       |   2 +-
 pkgs/tools/security/deepsecrets/default.nix   |   2 +-
 pkgs/tools/security/flare-floss/default.nix   |   2 +-
 pkgs/tools/security/gallia/default.nix        |   2 +-
 pkgs/tools/security/stacs/default.nix         |   2 +-
 pkgs/top-level/python-packages.nix            |   2 +
 102 files changed, 326 insertions(+), 323 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pydantic/default.nix
 create mode 100644 pkgs/development/python-modules/pydantic_1/default.nix

diff --git a/pkgs/applications/misc/dbx/default.nix b/pkgs/applications/misc/dbx/default.nix
index e8b0d4cc7228..753876745966 100644
--- a/pkgs/applications/misc/dbx/default.nix
+++ b/pkgs/applications/misc/dbx/default.nix
@@ -38,7 +38,7 @@ python3.pkgs.buildPythonApplication rec {
     jinja2
     mlflow
     pathspec
-    pydantic
+    pydantic_1
     pyyaml
     requests
     retry
diff --git a/pkgs/applications/misc/nimbo/default.nix b/pkgs/applications/misc/nimbo/default.nix
index 5ad86eeccd44..1d9354c4c50a 100644
--- a/pkgs/applications/misc/nimbo/default.nix
+++ b/pkgs/applications/misc/nimbo/default.nix
@@ -30,7 +30,7 @@ python3.pkgs.buildPythonApplication rec {
     requests
     click
     pyyaml
-    pydantic
+    pydantic_1
   ];
 
   # nimbo tests require an AWS instance
diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index d74a639a4e9c..aafb991d7947 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -139,7 +139,7 @@ let
                 zeroconf
                 zipstream-ng
                 class-doc
-                pydantic
+                pydantic_1
               ] ++ lib.optionals stdenv.isDarwin [
                 py.pkgs.appdirs
               ];
diff --git a/pkgs/applications/networking/cloudflare-dyndns/default.nix b/pkgs/applications/networking/cloudflare-dyndns/default.nix
index 7f11ec257038..d0489a897d07 100644
--- a/pkgs/applications/networking/cloudflare-dyndns/default.nix
+++ b/pkgs/applications/networking/cloudflare-dyndns/default.nix
@@ -24,7 +24,7 @@ python3.pkgs.buildPythonApplication rec {
     attrs
     click
     cloudflare
-    pydantic
+    pydantic_1
     requests
   ];
 
diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
index 5bc1cb726443..96a5418addb7 100644
--- a/pkgs/applications/networking/p2p/tribler/default.nix
+++ b/pkgs/applications/networking/p2p/tribler/default.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
     service-identity
     twisted
     yappi
-    pydantic
+    pydantic_1
     anyio
   ]);
 
diff --git a/pkgs/applications/video/frigate/default.nix b/pkgs/applications/video/frigate/default.nix
index e61d27614758..cb1ce1a773e5 100644
--- a/pkgs/applications/video/frigate/default.nix
+++ b/pkgs/applications/video/frigate/default.nix
@@ -135,7 +135,7 @@ python.pkgs.buildPythonApplication rec {
     peewee
     peewee-migrate
     psutil
-    pydantic
+    pydantic_1
     pyyaml
     requests
     scipy
diff --git a/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix b/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix
index 78ff97b1ae1f..d11c4d818599 100644
--- a/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix
+++ b/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix
@@ -5,7 +5,7 @@
 , colorama
 , more-itertools
 , packaging
-, pydantic
+, pydantic_1
 , requests
 , pygobject3
 , gobject-introspection
@@ -33,7 +33,7 @@ buildPythonApplication rec {
     colorama
     more-itertools
     packaging
-    pydantic
+    pydantic_1
     requests
     pygobject3
   ];
diff --git a/pkgs/development/python-modules/aiolivisi/default.nix b/pkgs/development/python-modules/aiolivisi/default.nix
index 1cad96a9425b..704d86dc731b 100644
--- a/pkgs/development/python-modules/aiolivisi/default.nix
+++ b/pkgs/development/python-modules/aiolivisi/default.nix
@@ -2,7 +2,7 @@
 , aiohttp
 , buildPythonPackage
 , fetchPypi
-, pydantic
+, pydantic_1
 , pytestCheckHook
 , pythonOlder
 , websockets
@@ -29,7 +29,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     aiohttp
-    pydantic
+    pydantic_1
     websockets
   ];
 
diff --git a/pkgs/development/python-modules/aionotion/default.nix b/pkgs/development/python-modules/aionotion/default.nix
index 08235b793e00..0adf855bb656 100644
--- a/pkgs/development/python-modules/aionotion/default.nix
+++ b/pkgs/development/python-modules/aionotion/default.nix
@@ -4,7 +4,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
-, pydantic
+, pydantic_1
 , pytest-aiohttp
 , pytest-asyncio
 , pytest-cov
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     aiohttp
-    pydantic
+    pydantic_1
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/aioopenexchangerates/default.nix b/pkgs/development/python-modules/aioopenexchangerates/default.nix
index 3ca5f7108822..b3b740d0544f 100644
--- a/pkgs/development/python-modules/aioopenexchangerates/default.nix
+++ b/pkgs/development/python-modules/aioopenexchangerates/default.nix
@@ -1,7 +1,7 @@
 { lib
 , aiohttp
 , aioresponses
-, pydantic
+, pydantic_1
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     aiohttp
-    pydantic
+    pydantic_1
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/aiopurpleair/default.nix b/pkgs/development/python-modules/aiopurpleair/default.nix
index 5f74bc55cbd1..bf8719c8085e 100644
--- a/pkgs/development/python-modules/aiopurpleair/default.nix
+++ b/pkgs/development/python-modules/aiopurpleair/default.nix
@@ -4,7 +4,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
-, pydantic
+, pydantic_1
 , pytest-aiohttp
 , pytest-asyncio
 , pytestCheckHook
@@ -36,7 +36,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     aiohttp
-    pydantic
+    pydantic_1
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/aiortm/default.nix b/pkgs/development/python-modules/aiortm/default.nix
index c4e0d9c5aa47..7f107db80f63 100644
--- a/pkgs/development/python-modules/aiortm/default.nix
+++ b/pkgs/development/python-modules/aiortm/default.nix
@@ -4,7 +4,7 @@
 , buildPythonPackage
 , click
 , fetchFromGitHub
-, pydantic
+, pydantic_1
 , poetry-core
 , pytestCheckHook
 , pythonOlder
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     aiohttp
     click
-    pydantic
+    pydantic_1
     yarl
   ];
 
diff --git a/pkgs/development/python-modules/app-model/default.nix b/pkgs/development/python-modules/app-model/default.nix
index c906b316d46e..717dd597d201 100644
--- a/pkgs/development/python-modules/app-model/default.nix
+++ b/pkgs/development/python-modules/app-model/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , in-n-out
 , psygnal
-, pydantic
+, pydantic_1
 , pytestCheckHook
 , pythonOlder
 , typing-extensions
@@ -34,7 +34,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     psygnal
-    pydantic
+    pydantic_1
     in-n-out
     typing-extensions
   ];
diff --git a/pkgs/development/python-modules/argilla/default.nix b/pkgs/development/python-modules/argilla/default.nix
index c04310d28b0d..ce28b3cf7147 100644
--- a/pkgs/development/python-modules/argilla/default.nix
+++ b/pkgs/development/python-modules/argilla/default.nix
@@ -7,7 +7,7 @@
 , rich
 , backoff
 , packaging
-, pydantic
+, pydantic_1
 , typer
 , tqdm
 , wrapt
@@ -144,7 +144,7 @@ buildPythonPackage {
     deprecated
     packaging
     pandas
-    pydantic
+    pydantic_1
     wrapt
     numpy
     tqdm
diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
index 3494ce92dddc..75d4658a0bcb 100644
--- a/pkgs/development/python-modules/aws-sam-translator/default.nix
+++ b/pkgs/development/python-modules/aws-sam-translator/default.nix
@@ -6,7 +6,7 @@
 , jsonschema
 , mock
 , parameterized
-, pydantic
+, pydantic_1
 , pytest-env
 , pytest-rerunfailures
 , pytest-xdist
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     boto3
     jsonschema
-    pydantic
+    pydantic_1
     typing-extensions
   ];
 
diff --git a/pkgs/development/python-modules/camel-converter/default.nix b/pkgs/development/python-modules/camel-converter/default.nix
index cc9c345d3fb0..60aa13daf5de 100644
--- a/pkgs/development/python-modules/camel-converter/default.nix
+++ b/pkgs/development/python-modules/camel-converter/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
-, pydantic
+, pydantic_1
 , pytestCheckHook
 , pythonOlder
 }:
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   passthru.optional-dependencies = {
     pydantic = [
-      pydantic
+      pydantic_1
     ];
   };
 
diff --git a/pkgs/development/python-modules/cirq-rigetti/default.nix b/pkgs/development/python-modules/cirq-rigetti/default.nix
index b3bd2d3a0549..3669a9c35922 100644
--- a/pkgs/development/python-modules/cirq-rigetti/default.nix
+++ b/pkgs/development/python-modules/cirq-rigetti/default.nix
@@ -9,7 +9,7 @@
 , idna
 , httpx
 , iso8601
-, pydantic
+, pydantic_1
 , pyjwt
 , pyquil
 , python-dateutil
@@ -58,7 +58,7 @@ buildPythonPackage rec {
     httpx
     idna
     iso8601
-    pydantic
+    pydantic_1
     pyjwt
     pyquil
     python-dateutil
diff --git a/pkgs/development/python-modules/confection/default.nix b/pkgs/development/python-modules/confection/default.nix
index 40e388b0659b..d7f9f1c47b83 100644
--- a/pkgs/development/python-modules/confection/default.nix
+++ b/pkgs/development/python-modules/confection/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pydantic
+, pydantic_1
 , pytestCheckHook
 , pythonOlder
 , srsly
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    pydantic
+    pydantic_1
     srsly
   ];
 
diff --git a/pkgs/development/python-modules/correctionlib/default.nix b/pkgs/development/python-modules/correctionlib/default.nix
index 41ac4a8f8f36..944a08db84a3 100644
--- a/pkgs/development/python-modules/correctionlib/default.nix
+++ b/pkgs/development/python-modules/correctionlib/default.nix
@@ -7,7 +7,7 @@
 , setuptools
 , setuptools-scm
 , pybind11
-, pydantic
+, pydantic_1
 , pytestCheckHook
 , rich
 , scipy
@@ -38,7 +38,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    pydantic
+    pydantic_1
     rich
   ];
 
diff --git a/pkgs/development/python-modules/demetriek/default.nix b/pkgs/development/python-modules/demetriek/default.nix
index b553a1b0837a..11fba614d368 100644
--- a/pkgs/development/python-modules/demetriek/default.nix
+++ b/pkgs/development/python-modules/demetriek/default.nix
@@ -3,7 +3,7 @@
 , awesomeversion
 , backoff
 , buildPythonPackage
-, pydantic
+, pydantic_1
 , fetchFromGitHub
 , poetry-core
 , yarl
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     aiohttp
     awesomeversion
     backoff
-    pydantic
+    pydantic_1
     yarl
   ];
 
diff --git a/pkgs/development/python-modules/dependency-injector/default.nix b/pkgs/development/python-modules/dependency-injector/default.nix
index ff00a9fd200a..2b0755131e8b 100644
--- a/pkgs/development/python-modules/dependency-injector/default.nix
+++ b/pkgs/development/python-modules/dependency-injector/default.nix
@@ -7,7 +7,7 @@
 , httpx
 , mypy-boto3-s3
 , numpy
-, pydantic
+, pydantic_1
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
@@ -39,7 +39,7 @@ buildPythonPackage rec {
       aiohttp
     ];
     pydantic = [
-      pydantic
+      pydantic_1
     ];
     flask = [
       flask
diff --git a/pkgs/development/python-modules/django-two-factor-auth/default.nix b/pkgs/development/python-modules/django-two-factor-auth/default.nix
index 7ca684149800..8581169f24cc 100644
--- a/pkgs/development/python-modules/django-two-factor-auth/default.nix
+++ b/pkgs/development/python-modules/django-two-factor-auth/default.nix
@@ -6,7 +6,7 @@
 , django-phonenumber-field
 , fetchFromGitHub
 , phonenumbers
-, pydantic
+, pydantic_1
 , pythonOlder
 , pythonRelaxDepsHook
 , qrcode
@@ -54,7 +54,7 @@ buildPythonPackage rec {
       twilio
     ];
     webauthn = [
-      pydantic
+      pydantic_1
       webauthn
     ];
     # yubikey = [
diff --git a/pkgs/development/python-modules/elgato/default.nix b/pkgs/development/python-modules/elgato/default.nix
index 92b4cad66b5c..2e9121a2e71f 100644
--- a/pkgs/development/python-modules/elgato/default.nix
+++ b/pkgs/development/python-modules/elgato/default.nix
@@ -4,7 +4,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
-, pydantic
+, pydantic_1
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
@@ -31,7 +31,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     aiohttp
-    pydantic
+    pydantic_1
     yarl
   ];
 
diff --git a/pkgs/development/python-modules/fastapi-mail/default.nix b/pkgs/development/python-modules/fastapi-mail/default.nix
index 52d3c4435724..34fad0f6558b 100644
--- a/pkgs/development/python-modules/fastapi-mail/default.nix
+++ b/pkgs/development/python-modules/fastapi-mail/default.nix
@@ -10,7 +10,7 @@
 , httpx
 , jinja2
 , poetry-core
-, pydantic
+, pydantic_1
 , pytest-asyncio
 , pytestCheckHook
 , python-multipart
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     fastapi
     httpx
     jinja2
-    pydantic
+    pydantic_1
     python-multipart
   ];
 
diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index 48a4c483c9c3..685c8ec39a2a 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pydantic
+, pydantic_1
 , starlette
 , pytestCheckHook
 , pytest-asyncio
@@ -45,7 +45,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     starlette
-    pydantic
+    pydantic_1
   ];
 
   nativeCheckInputs = [
@@ -63,7 +63,7 @@ buildPythonPackage rec {
     trio
   ]
   ++ passlib.optional-dependencies.bcrypt
-  ++ pydantic.optional-dependencies.email;
+  ++ pydantic_1.optional-dependencies.email;
 
   pytestFlagsArray = [
     # ignoring deprecation warnings to avoid test failure from
diff --git a/pkgs/development/python-modules/gcal-sync/default.nix b/pkgs/development/python-modules/gcal-sync/default.nix
index ed42e3561141..4bc9ce0edda6 100644
--- a/pkgs/development/python-modules/gcal-sync/default.nix
+++ b/pkgs/development/python-modules/gcal-sync/default.nix
@@ -4,7 +4,7 @@
 , fetchFromGitHub
 , freezegun
 , ical
-, pydantic
+, pydantic_1
 , pytest-aiohttp
 , pytest-asyncio
 , pytestCheckHook
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     aiohttp
     ical
-    pydantic
+    pydantic_1
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/google-nest-sdm/default.nix b/pkgs/development/python-modules/google-nest-sdm/default.nix
index e62472f6bb2a..723d5b4cda1f 100644
--- a/pkgs/development/python-modules/google-nest-sdm/default.nix
+++ b/pkgs/development/python-modules/google-nest-sdm/default.nix
@@ -6,7 +6,7 @@
 , google-auth
 , google-auth-oauthlib
 , google-cloud-pubsub
-, pydantic
+, pydantic_1
 , pytest-aiohttp
 , pytest-asyncio
 , pytestCheckHook
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     google-auth
     google-auth-oauthlib
     google-cloud-pubsub
-    pydantic
+    pydantic_1
     requests-oauthlib
   ];
 
diff --git a/pkgs/development/python-modules/huum/default.nix b/pkgs/development/python-modules/huum/default.nix
index 68cba094ab31..781af84ed1c0 100644
--- a/pkgs/development/python-modules/huum/default.nix
+++ b/pkgs/development/python-modules/huum/default.nix
@@ -3,7 +3,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
-, pydantic
+, pydantic_1
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
@@ -29,7 +29,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     aiohttp
-    pydantic
+    pydantic_1
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/hypothesis-auto/default.nix b/pkgs/development/python-modules/hypothesis-auto/default.nix
index 49638e825823..0632a5c6513f 100644
--- a/pkgs/development/python-modules/hypothesis-auto/default.nix
+++ b/pkgs/development/python-modules/hypothesis-auto/default.nix
@@ -4,7 +4,7 @@
 , fetchpatch
 , hypothesis
 , poetry-core
-, pydantic
+, pydantic_1
 , pytest
 , pythonOlder
 }:
@@ -41,7 +41,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    pydantic
+    pydantic_1
     hypothesis
     pytest
   ];
diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index 74f444485872..32b526897baa 100644
--- a/pkgs/development/python-modules/ical/default.nix
+++ b/pkgs/development/python-modules/ical/default.nix
@@ -7,7 +7,7 @@
 , tzdata
 , py
 , pyparsing
-, pydantic
+, pydantic_1
 , pytest-asyncio
 , pytest-benchmark
 , pytest-golden
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     emoji
     python-dateutil
     tzdata
-    pydantic
+    pydantic_1
     pyparsing
   ];
 
diff --git a/pkgs/development/python-modules/inflect/default.nix b/pkgs/development/python-modules/inflect/default.nix
index 9805f72ef830..6e66c91b2528 100644
--- a/pkgs/development/python-modules/inflect/default.nix
+++ b/pkgs/development/python-modules/inflect/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , isPy27
 , setuptools-scm
-, pydantic
+, pydantic_1
 , pytestCheckHook
 }:
 
@@ -20,7 +20,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ setuptools-scm ];
 
-  propagatedBuildInputs = [ pydantic ];
+  propagatedBuildInputs = [ pydantic_1 ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
diff --git a/pkgs/development/python-modules/intellifire4py/default.nix b/pkgs/development/python-modules/intellifire4py/default.nix
index 6266e60f7284..11504cd7384a 100644
--- a/pkgs/development/python-modules/intellifire4py/default.nix
+++ b/pkgs/development/python-modules/intellifire4py/default.nix
@@ -4,7 +4,7 @@
 , asynctest
 , buildPythonPackage
 , fetchFromGitHub
-, pydantic
+, pydantic_1
 , pytest-mock
 , pytestCheckHook
 , pythonOlder
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     aenum
     aiohttp
-    pydantic
+    pydantic_1
     requests
   ];
 
diff --git a/pkgs/development/python-modules/jedi-language-server/default.nix b/pkgs/development/python-modules/jedi-language-server/default.nix
index 35749407a36e..dc677d3e95b8 100644
--- a/pkgs/development/python-modules/jedi-language-server/default.nix
+++ b/pkgs/development/python-modules/jedi-language-server/default.nix
@@ -6,7 +6,7 @@
 , lsprotocol
 , poetry-core
 , pygls
-, pydantic
+, pydantic_1
 , pyhamcrest
 , pytestCheckHook
 , python-jsonrpc-server
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     docstring-to-markdown
     jedi
     lsprotocol
-    pydantic
+    pydantic_1
     pygls
   ];
 
diff --git a/pkgs/development/python-modules/kanidm/default.nix b/pkgs/development/python-modules/kanidm/default.nix
index eb60f61d5f3c..10697ebff22b 100644
--- a/pkgs/development/python-modules/kanidm/default.nix
+++ b/pkgs/development/python-modules/kanidm/default.nix
@@ -9,7 +9,7 @@
 
 # propagates
 , aiohttp
-, pydantic
+, pydantic_1
 , toml
 
 # tests
@@ -39,7 +39,7 @@ buildPythonPackage {
 
   propagatedBuildInputs = [
     aiohttp
-    pydantic
+    pydantic_1
     toml
   ];
 
diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
index f5c9bdfed9e2..c630012f3e4c 100644
--- a/pkgs/development/python-modules/labelbox/default.nix
+++ b/pkgs/development/python-modules/labelbox/default.nix
@@ -13,7 +13,7 @@
   # , opencv-python
 , packaging
 , pillow
-, pydantic
+, pydantic_1
   # , pygeotile
 , pyproj
 , pytest-cases
@@ -59,7 +59,7 @@ buildPythonPackage rec {
     backoff
     google-api-core
     ndjson
-    pydantic
+    pydantic_1
     requests
     tqdm
   ];
diff --git a/pkgs/development/python-modules/langchainplus-sdk/default.nix b/pkgs/development/python-modules/langchainplus-sdk/default.nix
index 1ea97ccdb11e..64304116c04a 100644
--- a/pkgs/development/python-modules/langchainplus-sdk/default.nix
+++ b/pkgs/development/python-modules/langchainplus-sdk/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , poetry-core
-, pydantic
+, pydantic_1
 , pythonOlder
 , requests
 , tenacity
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    pydantic
+    pydantic_1
     requests
     tenacity
   ];
diff --git a/pkgs/development/python-modules/maison/default.nix b/pkgs/development/python-modules/maison/default.nix
index 8fa3393d1e93..7d358c715811 100644
--- a/pkgs/development/python-modules/maison/default.nix
+++ b/pkgs/development/python-modules/maison/default.nix
@@ -3,7 +3,7 @@
 , click
 , fetchFromGitHub
 , poetry-core
-, pydantic
+, pydantic_1
 , pytestCheckHook
 , pythonOlder
 , toml
@@ -29,7 +29,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     click
-    pydantic
+    pydantic_1
     toml
   ];
 
diff --git a/pkgs/development/python-modules/manifest-ml/default.nix b/pkgs/development/python-modules/manifest-ml/default.nix
index 71d7d3e26d31..0311156cd37d 100644
--- a/pkgs/development/python-modules/manifest-ml/default.nix
+++ b/pkgs/development/python-modules/manifest-ml/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , pythonOlder
 , numpy
-, pydantic
+, pydantic_1
 , redis
 , requests
 , aiohttp
@@ -41,7 +41,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     numpy
-    pydantic
+    pydantic_1
     redis
     requests
     aiohttp
diff --git a/pkgs/development/python-modules/monty/default.nix b/pkgs/development/python-modules/monty/default.nix
index 37107a1b1b52..9a35125407fb 100644
--- a/pkgs/development/python-modules/monty/default.nix
+++ b/pkgs/development/python-modules/monty/default.nix
@@ -4,7 +4,7 @@
 , msgpack
 , numpy
 , pandas
-, pydantic
+, pydantic_1
 , pymongo
 , pytestCheckHook
 , pythonOlder
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     numpy
     pandas
-    pydantic
+    pydantic_1
     pymongo
     pytestCheckHook
   ];
diff --git a/pkgs/development/python-modules/napari-npe2/default.nix b/pkgs/development/python-modules/napari-npe2/default.nix
index fc81042527b8..97ca6611fd62 100644
--- a/pkgs/development/python-modules/napari-npe2/default.nix
+++ b/pkgs/development/python-modules/napari-npe2/default.nix
@@ -6,7 +6,7 @@
 , magicgui
 , napari # reverse dependency, for tests
 , psygnal
-, pydantic
+, pydantic_1
 , pythonOlder
 , pytomlpp
 , pyyaml
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     appdirs
     build
     magicgui
-    pydantic
+    pydantic_1
     pytomlpp
     pyyaml
     rich
diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix
index 769134bcd4e5..6f6aa27ad4ae 100644
--- a/pkgs/development/python-modules/napari/default.nix
+++ b/pkgs/development/python-modules/napari/default.nix
@@ -17,7 +17,7 @@
 , numpydoc
 , pint
 , psutil
-, pydantic
+, pydantic_1
 , pyopengl
 , pillow
 , pythonOlder
@@ -81,7 +81,7 @@ mkDerivationWith buildPythonPackage rec {
     pint
     pillow
     psutil
-    pydantic
+    pydantic_1
     pyopengl
     pyyaml
     scikit-image
diff --git a/pkgs/development/python-modules/open-meteo/default.nix b/pkgs/development/python-modules/open-meteo/default.nix
index 4aec00f312b2..eb2a9b82431c 100644
--- a/pkgs/development/python-modules/open-meteo/default.nix
+++ b/pkgs/development/python-modules/open-meteo/default.nix
@@ -4,7 +4,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
-, pydantic
+, pydantic_1
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     aiohttp
     aresponses
-    pydantic
+    pydantic_1
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/openapi-schema-pydantic/default.nix b/pkgs/development/python-modules/openapi-schema-pydantic/default.nix
index 1930dc237f05..d2265535ee10 100644
--- a/pkgs/development/python-modules/openapi-schema-pydantic/default.nix
+++ b/pkgs/development/python-modules/openapi-schema-pydantic/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
-, pydantic
+, pydantic_1
 , pytestCheckHook
 }:
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    pydantic
+    pydantic_1
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/ormar/default.nix b/pkgs/development/python-modules/ormar/default.nix
index 90b56b3cd4d7..ba6d3a8784b5 100644
--- a/pkgs/development/python-modules/ormar/default.nix
+++ b/pkgs/development/python-modules/ormar/default.nix
@@ -15,7 +15,7 @@
 , orjson
 , poetry-core
 , psycopg2
-, pydantic
+, pydantic_1
 , pymysql
 , pytest-asyncio
 , pytestCheckHook
@@ -53,7 +53,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     databases
     psycopg2
-    pydantic
+    pydantic_1
     sqlalchemy
     psycopg2
   ] ++ lib.optionals (pythonOlder "3.8") [
diff --git a/pkgs/development/python-modules/ovoenergy/default.nix b/pkgs/development/python-modules/ovoenergy/default.nix
index 1aaf94710311..71ee9eb98258 100644
--- a/pkgs/development/python-modules/ovoenergy/default.nix
+++ b/pkgs/development/python-modules/ovoenergy/default.nix
@@ -4,7 +4,7 @@
 , click
 , fetchFromGitHub
 , incremental
-, pydantic
+, pydantic_1
 , pythonOlder
 , typer
 }:
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     aiohttp
     click
-    pydantic
+    pydantic_1
     typer
   ];
 
diff --git a/pkgs/development/python-modules/peco/default.nix b/pkgs/development/python-modules/peco/default.nix
index 961b0c623d92..890f58ece249 100644
--- a/pkgs/development/python-modules/peco/default.nix
+++ b/pkgs/development/python-modules/peco/default.nix
@@ -2,7 +2,7 @@
 , aiohttp
 , buildPythonPackage
 , fetchPypi
-, pydantic
+, pydantic_1
 , pythonOlder
 , setuptools
 }:
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     aiohttp
-    pydantic
+    pydantic_1
   ];
 
   # Module has no tests
diff --git a/pkgs/development/python-modules/psygnal/default.nix b/pkgs/development/python-modules/psygnal/default.nix
index c4a1565ccc2d..59e8fe79ec3e 100644
--- a/pkgs/development/python-modules/psygnal/default.nix
+++ b/pkgs/development/python-modules/psygnal/default.nix
@@ -5,7 +5,7 @@
 , hatchling
 , mypy-extensions
 , numpy
-, pydantic
+, pydantic_1
 , pytestCheckHook
 , pythonOlder
 , typing-extensions
@@ -40,7 +40,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     numpy
-    pydantic
+    pydantic_1
     pytestCheckHook
     wrapt
   ];
diff --git a/pkgs/development/python-modules/pvo/default.nix b/pkgs/development/python-modules/pvo/default.nix
index 6f3f698fe2c7..f2d6524bc3f1 100644
--- a/pkgs/development/python-modules/pvo/default.nix
+++ b/pkgs/development/python-modules/pvo/default.nix
@@ -4,7 +4,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
-, pydantic
+, pydantic_1
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
@@ -31,7 +31,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     aiohttp
-    pydantic
+    pydantic_1
     yarl
   ];
 
diff --git a/pkgs/development/python-modules/pyaussiebb/default.nix b/pkgs/development/python-modules/pyaussiebb/default.nix
index 1fcb88c0c77e..d592aa8c19b7 100644
--- a/pkgs/development/python-modules/pyaussiebb/default.nix
+++ b/pkgs/development/python-modules/pyaussiebb/default.nix
@@ -3,7 +3,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , loguru
-, pydantic
+, pydantic_1
 , poetry-core
 , pythonOlder
 , requests
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     aiohttp
     requests
     loguru
-    pydantic
+    pydantic_1
   ];
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/pycfmodel/default.nix b/pkgs/development/python-modules/pycfmodel/default.nix
index 4147e01668a3..0912a68df5db 100644
--- a/pkgs/development/python-modules/pycfmodel/default.nix
+++ b/pkgs/development/python-modules/pycfmodel/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , httpx
-, pydantic
+, pydantic_1
 , pytestCheckHook
 , pythonOlder
 }:
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    pydantic
+    pydantic_1
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/pydantic-scim/default.nix b/pkgs/development/python-modules/pydantic-scim/default.nix
index 06a08cb445af..e0b812d8ae4e 100644
--- a/pkgs/development/python-modules/pydantic-scim/default.nix
+++ b/pkgs/development/python-modules/pydantic-scim/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pydantic
+, pydantic_1
 , setuptools-scm
 }:
 
@@ -29,8 +29,8 @@ buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [
-    pydantic
-  ] ++ pydantic.optional-dependencies.email;
+    pydantic_1
+  ] ++ pydantic_1.optional-dependencies.email;
 
   pythonImportsCheck = [
     "pydanticscim"
diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
deleted file mode 100644
index ea4943a06506..000000000000
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ /dev/null
@@ -1,141 +0,0 @@
-{ lib
-, stdenv
-, buildPythonPackage
-, autoflake
-, cython
-, devtools
-, email-validator
-, fetchFromGitHub
-, fetchpatch
-, pytest-mock
-, pytestCheckHook
-, python-dotenv
-, pythonAtLeast
-, pythonOlder
-, pyupgrade
-, typing-extensions
-# dependencies for building documentation.
-# docs fail to build in Darwin sandbox: https://github.com/samuelcolvin/pydantic/issues/4245
-, withDocs ? (stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.isDarwin && pythonAtLeast "3.10")
-, ansi2html
-, markdown-include
-, mike
-, mkdocs
-, mkdocs-exclude
-, mkdocs-material
-, mdx-truly-sane-lists
-, sqlalchemy
-, ujson
-, orjson
-, hypothesis
-, libxcrypt
-}:
-
-buildPythonPackage rec {
-  pname = "pydantic";
-  version = "1.10.9";
-  format = "setuptools";
-
-  outputs = [
-    "out"
-  ] ++ lib.optionals withDocs [
-    "doc"
-  ];
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "pydantic";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-POqMxBJUFFS1TnO9h5W7jYwFlukBOng0zbtq4kzmMB4=";
-  };
-
-  patches = [
-    # Fixes racy doctests build failures on really fast machines
-    # FIXME: remove after next release
-    (fetchpatch {
-      url = "https://github.com/pydantic/pydantic/pull/6103/commits/f05014a30340e608155683aaca17d275f93a0380.diff";
-      hash = "sha256-sr47hpl37SSFFbK+/h3hGlF6Pl6L8XPKDU0lZZV7Vzs=";
-    })
-  ];
-
-  postPatch = ''
-    sed -i '/flake8/ d' Makefile
-  '';
-
-  buildInputs = lib.optionals (pythonOlder "3.9") [
-    libxcrypt
-  ];
-
-  nativeBuildInputs = [
-    cython
-  ] ++ lib.optionals withDocs [
-    # dependencies for building documentation
-    autoflake
-    ansi2html
-    markdown-include
-    mdx-truly-sane-lists
-    mike
-    mkdocs
-    mkdocs-exclude
-    mkdocs-material
-    sqlalchemy
-    ujson
-    orjson
-    hypothesis
-  ];
-
-  propagatedBuildInputs = [
-    devtools
-    pyupgrade
-    typing-extensions
-  ];
-
-  passthru.optional-dependencies = {
-    dotenv = [
-      python-dotenv
-    ];
-    email = [
-      email-validator
-    ];
-  };
-
-  nativeCheckInputs = [
-    pytest-mock
-    pytestCheckHook
-  ] ++ lib.flatten (lib.attrValues passthru.optional-dependencies);
-
-  pytestFlagsArray = [
-    # https://github.com/pydantic/pydantic/issues/4817
-    "-W" "ignore::pytest.PytestReturnNotNoneWarning"
-  ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  # Must include current directory into PYTHONPATH, since documentation
-  # building process expects "import pydantic" to work.
-  preBuild = lib.optionalString withDocs ''
-    PYTHONPATH=$PWD:$PYTHONPATH make docs
-  '';
-
-  # Layout documentation in same way as "sphinxHook" does.
-  postInstall = lib.optionalString withDocs ''
-    mkdir -p $out/share/doc/$name
-    mv ./site $out/share/doc/$name/html
-  '';
-
-  enableParallelBuilding = true;
-
-  pythonImportsCheck = [ "pydantic" ];
-
-  meta = with lib; {
-    description = "Data validation and settings management using Python type hinting";
-    homepage = "https://github.com/pydantic/pydantic";
-    changelog = "https://github.com/pydantic/pydantic/blob/v${version}/HISTORY.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ wd15 ];
-  };
-}
diff --git a/pkgs/development/python-modules/pydantic_1/default.nix b/pkgs/development/python-modules/pydantic_1/default.nix
new file mode 100644
index 000000000000..a9cca15f27aa
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic_1/default.nix
@@ -0,0 +1,142 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, autoflake
+, cython
+, devtools
+, email-validator
+, fetchFromGitHub
+, fetchpatch
+, pytest-mock
+, pytestCheckHook
+, python-dotenv
+, pythonAtLeast
+, pythonOlder
+, pyupgrade
+, typing-extensions
+# dependencies for building documentation.
+# docs fail to build in Darwin sandbox: https://github.com/samuelcolvin/pydantic/issues/4245
+, withDocs ? (stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.isDarwin && pythonAtLeast "3.10")
+, ansi2html
+, markdown-include
+, mike
+, mkdocs
+, mkdocs-exclude
+, mkdocs-material
+, mdx-truly-sane-lists
+, sqlalchemy
+, ujson
+, orjson
+, hypothesis
+, libxcrypt
+}:
+
+buildPythonPackage rec {
+  pname = "pydantic";
+  version = "1.10.9";
+  format = "setuptools";
+
+  outputs = [
+    "out"
+  ] ++ lib.optionals withDocs [
+    "doc"
+  ];
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "pydantic";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-POqMxBJUFFS1TnO9h5W7jYwFlukBOng0zbtq4kzmMB4=";
+  };
+
+  patches = [
+    # Fixes racy doctests build failures on really fast machines
+    # FIXME: remove after next release
+    (fetchpatch {
+      url = "https://github.com/pydantic/pydantic/pull/6103/commits/f05014a30340e608155683aaca17d275f93a0380.diff";
+      hash = "sha256-sr47hpl37SSFFbK+/h3hGlF6Pl6L8XPKDU0lZZV7Vzs=";
+    })
+  ];
+
+  postPatch = ''
+    sed -i '/flake8/ d' Makefile
+  '';
+
+  buildInputs = lib.optionals (pythonOlder "3.9") [
+    libxcrypt
+  ];
+
+  nativeBuildInputs = [
+    cython
+  ] ++ lib.optionals withDocs [
+    # dependencies for building documentation
+    autoflake
+    ansi2html
+    markdown-include
+    mdx-truly-sane-lists
+    mike
+    mkdocs
+    mkdocs-exclude
+    mkdocs-material
+    sqlalchemy
+    ujson
+    orjson
+    hypothesis
+  ];
+
+  propagatedBuildInputs = [
+    devtools
+    pyupgrade
+    typing-extensions
+  ];
+
+  passthru.optional-dependencies = {
+    dotenv = [
+      python-dotenv
+    ];
+    email = [
+      email-validator
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytest-mock
+    pytestCheckHook
+  ] ++ lib.flatten (lib.attrValues passthru.optional-dependencies);
+
+  pytestFlagsArray = [
+    # https://github.com/pydantic/pydantic/issues/4817
+    "-W" "ignore::pytest.PytestReturnNotNoneWarning"
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  # Must include current directory into PYTHONPATH, since documentation
+  # building process expects "import pydantic" to work.
+  preBuild = lib.optionalString withDocs ''
+    PYTHONPATH=$PWD:$PYTHONPATH make docs
+  '';
+
+  # Layout documentation in same way as "sphinxHook" does.
+  postInstall = lib.optionalString withDocs ''
+    mkdir -p $out/share/doc/$name
+    mv ./site $out/share/doc/$name/html
+  '';
+
+  enableParallelBuilding = true;
+
+  pythonImportsCheck = [ "pydantic" ];
+
+  meta = with lib; {
+    description = "Data validation and settings management using Python type hinting";
+    homepage = "https://github.com/pydantic/pydantic";
+    changelog = "https://github.com/pydantic/pydantic/blob/v${version}/HISTORY.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ wd15 ];
+  };
+}
+
diff --git a/pkgs/development/python-modules/pyrainbird/default.nix b/pkgs/development/python-modules/pyrainbird/default.nix
index a913923b2ce8..73f39c5bb2b6 100644
--- a/pkgs/development/python-modules/pyrainbird/default.nix
+++ b/pkgs/development/python-modules/pyrainbird/default.nix
@@ -6,7 +6,7 @@
 , ical
 , parameterized
 , pycryptodome
-, pydantic
+, pydantic_1
 , pytest-aiohttp
 , pytest-asyncio
 , pytest-golden
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     aiohttp-retry
     ical
     pycryptodome
-    pydantic
+    pydantic_1
     python-dateutil
     pyyaml
     requests
diff --git a/pkgs/development/python-modules/python-bsblan/default.nix b/pkgs/development/python-modules/python-bsblan/default.nix
index 7a3cc86a2204..a4e3540b6366 100644
--- a/pkgs/development/python-modules/python-bsblan/default.nix
+++ b/pkgs/development/python-modules/python-bsblan/default.nix
@@ -5,7 +5,7 @@
 , fetchFromGitHub
 , packaging
 , poetry-core
-, pydantic
+, pydantic_1
 , pytest-asyncio
 , pytest-mock
 , pytestCheckHook
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     aiohttp
     packaging
-    pydantic
+    pydantic_1
     yarl
   ];
 
diff --git a/pkgs/development/python-modules/python-kasa/default.nix b/pkgs/development/python-modules/python-kasa/default.nix
index acbb9383e12b..e8d0e71ee6e9 100644
--- a/pkgs/development/python-modules/python-kasa/default.nix
+++ b/pkgs/development/python-modules/python-kasa/default.nix
@@ -6,7 +6,7 @@
 , kasa-crypt
 , orjson
 , poetry-core
-, pydantic
+, pydantic_1
 , pytest-asyncio
 , pytest-mock
 , pytestCheckHook
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     anyio
     asyncclick
-    pydantic
+    pydantic_1
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/python-opensky/default.nix b/pkgs/development/python-modules/python-opensky/default.nix
index e81e4ebbe683..afb8780d77c2 100644
--- a/pkgs/development/python-modules/python-opensky/default.nix
+++ b/pkgs/development/python-modules/python-opensky/default.nix
@@ -4,7 +4,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
-, pydantic
+, pydantic_1
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
@@ -39,7 +39,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     aiohttp
-    pydantic
+    pydantic_1
     yarl
   ];
 
diff --git a/pkgs/development/python-modules/pytoolconfig/default.nix b/pkgs/development/python-modules/pytoolconfig/default.nix
index 8c49cc766d00..1164117bc67a 100644
--- a/pkgs/development/python-modules/pytoolconfig/default.nix
+++ b/pkgs/development/python-modules/pytoolconfig/default.nix
@@ -17,7 +17,7 @@
 , packaging
 
 # optionals
-, pydantic
+, pydantic_1
 , platformdirs
 , sphinx
 , tabulate
@@ -70,7 +70,7 @@ buildPythonPackage rec {
 
   passthru.optional-dependencies = {
     validation = [
-      pydantic
+      pydantic_1
     ];
     global = [
       platformdirs
diff --git a/pkgs/development/python-modules/pytraccar/default.nix b/pkgs/development/python-modules/pytraccar/default.nix
index f854589103a1..f5914df25d5a 100644
--- a/pkgs/development/python-modules/pytraccar/default.nix
+++ b/pkgs/development/python-modules/pytraccar/default.nix
@@ -4,7 +4,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
-, pydantic
+, pydantic_1
 , pytestCheckHook
 , pytest-asyncio
 , pythonOlder
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     aiohttp
-    pydantic
+    pydantic_1
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/pytradfri/default.nix b/pkgs/development/python-modules/pytradfri/default.nix
index 83ab0a9879f3..b736d64bae6e 100644
--- a/pkgs/development/python-modules/pytradfri/default.nix
+++ b/pkgs/development/python-modules/pytradfri/default.nix
@@ -4,7 +4,7 @@
 , fetchFromGitHub
 , aiocoap
 , dtlssocket
-, pydantic
+, pydantic_1
 , pytestCheckHook
 }:
 
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    pydantic
+    pydantic_1
   ];
 
   passthru.optional-dependencies = {
diff --git a/pkgs/development/python-modules/pyunifiprotect/default.nix b/pkgs/development/python-modules/pyunifiprotect/default.nix
index e2c02fcc559e..bf2d0a5b935d 100644
--- a/pkgs/development/python-modules/pyunifiprotect/default.nix
+++ b/pkgs/development/python-modules/pyunifiprotect/default.nix
@@ -11,7 +11,7 @@
 , pillow
 , poetry-core
 , py
-, pydantic
+, pydantic_1
 , pyjwt
 , pytest-aiohttp
 , pytest-asyncio
@@ -63,7 +63,7 @@ buildPythonPackage rec {
     orjson
     packaging
     pillow
-    pydantic
+    pydantic_1
     pyjwt
     pytz
     typer
diff --git a/pkgs/development/python-modules/qcelemental/default.nix b/pkgs/development/python-modules/qcelemental/default.nix
index 7b12781ba160..22caef2ad943 100644
--- a/pkgs/development/python-modules/qcelemental/default.nix
+++ b/pkgs/development/python-modules/qcelemental/default.nix
@@ -5,7 +5,7 @@
 , networkx
 , numpy
 , pint
-, pydantic
+, pydantic_1
 , pytestCheckHook
 , pythonOlder
 }:
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     networkx
     numpy
     pint
-    pydantic
+    pydantic_1
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/qcengine/default.nix b/pkgs/development/python-modules/qcengine/default.nix
index abb84e1e7375..aa0c20c7117d 100644
--- a/pkgs/development/python-modules/qcengine/default.nix
+++ b/pkgs/development/python-modules/qcengine/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , psutil
 , py-cpuinfo
-, pydantic
+, pydantic_1
 , pytestCheckHook
 , pythonOlder
 , pyyaml
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     psutil
     py-cpuinfo
-    pydantic
+    pydantic_1
     pyyaml
     qcelemental
   ];
diff --git a/pkgs/development/python-modules/qcs-api-client/default.nix b/pkgs/development/python-modules/qcs-api-client/default.nix
index 8de6ba9e6dc5..8fdcc967323b 100644
--- a/pkgs/development/python-modules/qcs-api-client/default.nix
+++ b/pkgs/development/python-modules/qcs-api-client/default.nix
@@ -6,7 +6,7 @@
 , httpx
 , iso8601
 , poetry-core
-, pydantic
+, pydantic_1
 , pyjwt
 , pytest-asyncio
 , pytestCheckHook
@@ -57,7 +57,7 @@ buildPythonPackage rec {
     attrs
     httpx
     iso8601
-    pydantic
+    pydantic_1
     pyjwt
     python-dateutil
     retrying
diff --git a/pkgs/development/python-modules/qdrant-client/default.nix b/pkgs/development/python-modules/qdrant-client/default.nix
index 57e5ab8ee019..949a68a1d2ef 100644
--- a/pkgs/development/python-modules/qdrant-client/default.nix
+++ b/pkgs/development/python-modules/qdrant-client/default.nix
@@ -8,7 +8,7 @@
 , numpy
 , pytestCheckHook
 , poetry-core
-, pydantic
+, pydantic_1
 , pythonOlder
 , typing-extensions
 , urllib3
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     grpcio
     typing-extensions
     grpcio-tools
-    pydantic
+    pydantic_1
     urllib3
     h2
   ];
diff --git a/pkgs/development/python-modules/radios/default.nix b/pkgs/development/python-modules/radios/default.nix
index 047946b25175..c41c23c16529 100644
--- a/pkgs/development/python-modules/radios/default.nix
+++ b/pkgs/development/python-modules/radios/default.nix
@@ -9,7 +9,7 @@
 , backoff
 , cachetools
 , pycountry
-, pydantic
+, pydantic_1
 , yarl
 , pytest-asyncio
 , pytestCheckHook
@@ -47,7 +47,7 @@ buildPythonPackage rec {
     backoff
     cachetools
     pycountry
-    pydantic
+    pydantic_1
     yarl
   ];
 
diff --git a/pkgs/development/python-modules/ray/default.nix b/pkgs/development/python-modules/ray/default.nix
index 711e6bd34f35..b873eb14e396 100644
--- a/pkgs/development/python-modules/ray/default.nix
+++ b/pkgs/development/python-modules/ray/default.nix
@@ -35,7 +35,7 @@
 , protobuf3_20
 , psutil
 , pyarrow
-, pydantic
+, pydantic_1
 , python
 , pythonAtLeast
 , pythonOlder
@@ -145,7 +145,7 @@ buildPythonPackage rec {
     prometheus-client
     protobuf3_20
     psutil
-    pydantic
+    pydantic_1
     pyyaml
     requests
     setproctitle
diff --git a/pkgs/development/python-modules/rstcheck-core/default.nix b/pkgs/development/python-modules/rstcheck-core/default.nix
index 0a250a83fa5b..ec9040dff9d1 100644
--- a/pkgs/development/python-modules/rstcheck-core/default.nix
+++ b/pkgs/development/python-modules/rstcheck-core/default.nix
@@ -6,7 +6,7 @@
 , importlib-metadata
 , mock
 , poetry-core
-, pydantic
+, pydantic_1
 , pytest-mock
 , pytestCheckHook
 , pythonOlder
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     docutils
     importlib-metadata
-    pydantic
+    pydantic_1
     types-docutils
     typing-extensions
   ];
diff --git a/pkgs/development/python-modules/rstcheck/default.nix b/pkgs/development/python-modules/rstcheck/default.nix
index 22f160000830..42cfff585a0c 100644
--- a/pkgs/development/python-modules/rstcheck/default.nix
+++ b/pkgs/development/python-modules/rstcheck/default.nix
@@ -5,7 +5,7 @@
 , fetchFromGitHub
 , importlib-metadata
 , poetry-core
-, pydantic
+, pydantic_1
 , pytestCheckHook
 , pythonOlder
 , pythonRelaxDepsHook
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     rstcheck-core
     types-docutils
     typing-extensions
-    pydantic
+    pydantic_1
     typer
   ] ++ lib.optionals (pythonOlder "3.8") [
     typing-extensions
diff --git a/pkgs/development/python-modules/sfrbox-api/default.nix b/pkgs/development/python-modules/sfrbox-api/default.nix
index fce03188f85d..63de5fe8c5eb 100644
--- a/pkgs/development/python-modules/sfrbox-api/default.nix
+++ b/pkgs/development/python-modules/sfrbox-api/default.nix
@@ -5,7 +5,7 @@
 , fetchFromGitHub
 , httpx
 , poetry-core
-, pydantic
+, pydantic_1
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     click
     defusedxml
     httpx
-    pydantic
+    pydantic_1
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index a3cf5a63cf50..0fb646b1dbc6 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -14,7 +14,7 @@
 , packaging
 , pathy
 , preshed
-, pydantic
+, pydantic_1
 , pytest
 , python
 , pythonOlder
@@ -67,7 +67,7 @@ buildPythonPackage rec {
     packaging
     pathy
     preshed
-    pydantic
+    pydantic_1
     requests
     setuptools
     spacy-legacy
diff --git a/pkgs/development/python-modules/steamship/default.nix b/pkgs/development/python-modules/steamship/default.nix
index f43ba68f5794..528fcd6631da 100644
--- a/pkgs/development/python-modules/steamship/default.nix
+++ b/pkgs/development/python-modules/steamship/default.nix
@@ -4,7 +4,7 @@
 , setuptools-scm
 , pythonRelaxDepsHook
 , requests
-, pydantic
+, pydantic_1
 , aiohttp
 , inflection
 , fluent-logger
@@ -35,7 +35,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     requests
-    pydantic
+    pydantic_1
     aiohttp
     inflection
     fluent-logger
diff --git a/pkgs/development/python-modules/stravalib/default.nix b/pkgs/development/python-modules/stravalib/default.nix
index d41dcda8aba1..f25c662fc6e7 100644
--- a/pkgs/development/python-modules/stravalib/default.nix
+++ b/pkgs/development/python-modules/stravalib/default.nix
@@ -7,7 +7,7 @@
 , requests
 , units
 , pint
-, pydantic
+, pydantic_1
 , pytz
 , six
 }:
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     requests
     units
     pint
-    pydantic
+    pydantic_1
     pytz
     setuptools
     six
diff --git a/pkgs/development/python-modules/strawberry-graphql/default.nix b/pkgs/development/python-modules/strawberry-graphql/default.nix
index 98bd27072d16..cc15c42b64b5 100644
--- a/pkgs/development/python-modules/strawberry-graphql/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql/default.nix
@@ -18,7 +18,7 @@
 , opentelemetry-api
 , opentelemetry-sdk
 , poetry-core
-, pydantic
+, pydantic_1
 , pygments
 , pyinstrument
 , pytest-aiohttp
@@ -117,7 +117,7 @@ buildPythonPackage rec {
       opentelemetry-sdk
     ];
     pydantic = [
-      pydantic
+      pydantic_1
     ];
     sanic = [
       sanic
diff --git a/pkgs/development/python-modules/tailscale/default.nix b/pkgs/development/python-modules/tailscale/default.nix
index 806da0dc3e41..bf56f227645e 100644
--- a/pkgs/development/python-modules/tailscale/default.nix
+++ b/pkgs/development/python-modules/tailscale/default.nix
@@ -4,7 +4,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
-, pydantic
+, pydantic_1
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
@@ -38,7 +38,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     aiohttp
-    pydantic
+    pydantic_1
     yarl
   ];
 
diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
index a712f0078b9a..cfa5e7662be9 100644
--- a/pkgs/development/python-modules/thinc/default.nix
+++ b/pkgs/development/python-modules/thinc/default.nix
@@ -17,7 +17,7 @@
 , numpy
 , plac
 , preshed
-, pydantic
+, pydantic_1
 , pytestCheckHook
 , python
 , pythonOlder
@@ -57,7 +57,7 @@ buildPythonPackage rec {
     numpy
     plac
     preshed
-    pydantic
+    pydantic_1
     srsly
     tqdm
     wasabi
diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index dbeb2a01ca09..a49cf08bd534 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -35,7 +35,7 @@
 , fairscale
 , optuna
 , ray
-, pydantic
+, pydantic_1
 , uvicorn
 , fastapi
 , starlette
@@ -139,7 +139,7 @@ buildPythonPackage rec {
     # sigopt = [ sigopt ];
     # integrations = ray ++ optuna ++ sigopt;
     serving = [
-      pydantic
+      pydantic_1
       uvicorn
       fastapi
       starlette
diff --git a/pkgs/development/python-modules/typical/default.nix b/pkgs/development/python-modules/typical/default.nix
index 67d55e64243e..6c2082ccec6e 100644
--- a/pkgs/development/python-modules/typical/default.nix
+++ b/pkgs/development/python-modules/typical/default.nix
@@ -8,7 +8,7 @@
 , pandas
 , pendulum
 , poetry-core
-, pydantic
+, pydantic_1
 , pytestCheckHook
 , pythonOlder
 , sqlalchemy
@@ -44,7 +44,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pydantic
+    pydantic_1
     sqlalchemy
     pandas
   ];
diff --git a/pkgs/development/python-modules/vehicle/default.nix b/pkgs/development/python-modules/vehicle/default.nix
index e1d4531719b4..637ef83740b6 100644
--- a/pkgs/development/python-modules/vehicle/default.nix
+++ b/pkgs/development/python-modules/vehicle/default.nix
@@ -4,7 +4,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
-, pydantic
+, pydantic_1
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
@@ -31,7 +31,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     aiohttp
-    pydantic
+    pydantic_1
     yarl
   ];
 
diff --git a/pkgs/development/python-modules/versioningit/default.nix b/pkgs/development/python-modules/versioningit/default.nix
index 74a29ae175e9..3760c4fb1ddd 100644
--- a/pkgs/development/python-modules/versioningit/default.nix
+++ b/pkgs/development/python-modules/versioningit/default.nix
@@ -8,7 +8,7 @@
 , tomli
 , pytestCheckHook
 , build
-, pydantic
+, pydantic_1
 , pytest-mock
 , git
 , mercurial
@@ -45,7 +45,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     build
-    pydantic
+    pydantic_1
     pytest-mock
     git
     mercurial
diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 9ccb68067b72..60fef77a7ae9 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -28,7 +28,7 @@
 , promise
 , protobuf
 , psutil
-, pydantic
+, pydantic_1
 , pyfakefs
 , pytest-mock
 , pytest-xdist
@@ -111,7 +111,7 @@ buildPythonPackage rec {
     nbformat
     pandas
     parameterized
-    pydantic
+    pydantic_1
     pyfakefs
     pytest-mock
     pytest-xdist
diff --git a/pkgs/development/python-modules/webauthn/default.nix b/pkgs/development/python-modules/webauthn/default.nix
index 6d39ed74dda3..d9a2fb0ccead 100644
--- a/pkgs/development/python-modules/webauthn/default.nix
+++ b/pkgs/development/python-modules/webauthn/default.nix
@@ -4,7 +4,7 @@
 , asn1crypto
 , cbor2
 , pythonOlder
-, pydantic
+, pydantic_1
 , pyopenssl
 , pytestCheckHook
 }:
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     asn1crypto
     cbor2
-    pydantic
+    pydantic_1
     pyopenssl
   ];
 
diff --git a/pkgs/development/python-modules/withings-api/default.nix b/pkgs/development/python-modules/withings-api/default.nix
index 5be701fa298f..64bd2967b51f 100644
--- a/pkgs/development/python-modules/withings-api/default.nix
+++ b/pkgs/development/python-modules/withings-api/default.nix
@@ -6,7 +6,7 @@
 , arrow
 , requests-oauthlib
 , typing-extensions
-, pydantic
+, pydantic_1
 , responses
 , pytestCheckHook
 }:
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     arrow
     requests-oauthlib
     typing-extensions
-    pydantic
+    pydantic_1
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/xbox-webapi/default.nix b/pkgs/development/python-modules/xbox-webapi/default.nix
index e4701e806d9d..3e528a634ea2 100644
--- a/pkgs/development/python-modules/xbox-webapi/default.nix
+++ b/pkgs/development/python-modules/xbox-webapi/default.nix
@@ -6,7 +6,7 @@
 , appdirs
 , ecdsa
 , ms-cv
-, pydantic
+, pydantic_1
 , aresponses
 , pytest-asyncio
 , pytestCheckHook
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     appdirs
     ecdsa
     ms-cv
-    pydantic
+    pydantic_1
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/yolink-api/default.nix b/pkgs/development/python-modules/yolink-api/default.nix
index 766cfbe6b0e5..6c89e3a164cf 100644
--- a/pkgs/development/python-modules/yolink-api/default.nix
+++ b/pkgs/development/python-modules/yolink-api/default.nix
@@ -3,7 +3,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , asyncio-mqtt
-, pydantic
+, pydantic_1
 , pythonOlder
 , setuptools
 , tenacity
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     aiohttp
     asyncio-mqtt
-    pydantic
+    pydantic_1
     tenacity
   ];
 
diff --git a/pkgs/development/python-modules/zwave-js-server-python/default.nix b/pkgs/development/python-modules/zwave-js-server-python/default.nix
index 7c9de5a6fbef..11db6b748666 100644
--- a/pkgs/development/python-modules/zwave-js-server-python/default.nix
+++ b/pkgs/development/python-modules/zwave-js-server-python/default.nix
@@ -2,7 +2,7 @@
 , aiohttp
 , buildPythonPackage
 , fetchFromGitHub
-, pydantic
+, pydantic_1
 , pytest-aiohttp
 , pytestCheckHook
 , pythonOlder
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     aiohttp
-    pydantic
+    pydantic_1
   ];
 
   doCheck = lib.versionAtLeast pytest-aiohttp.version "1.0.0";
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
index ed8f1c99c44d..cee850ac7d20 100644
--- a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
@@ -3034,7 +3034,7 @@ lib.composeManyExtensions [
 
       flake8-mutable = super.flake8-mutable.overridePythonAttrs
         (old: { buildInputs = old.buildInputs or [ ] ++ [ self.pytest-runner ]; });
-      pydantic = super.pydantic.overridePythonAttrs
+      pydantic = super.pydantic_1.overridePythonAttrs
         (old: { buildInputs = old.buildInputs or [ ] ++ [ pkgs.libxcrypt ]; });
 
       y-py = super.y-py.override {
diff --git a/pkgs/games/grapejuice/default.nix b/pkgs/games/grapejuice/default.nix
index 629ecac05647..91d853dde0d4 100644
--- a/pkgs/games/grapejuice/default.nix
+++ b/pkgs/games/grapejuice/default.nix
@@ -51,7 +51,7 @@ python3Packages.buildPythonApplication rec  {
     requests
     unidecode
     click
-    pydantic
+    pydantic_1
   ];
 
   dontWrapGApps = true;
diff --git a/pkgs/servers/apache-airflow/python-package.nix b/pkgs/servers/apache-airflow/python-package.nix
index 49b29495197a..e0ba8d587751 100644
--- a/pkgs/servers/apache-airflow/python-package.nix
+++ b/pkgs/servers/apache-airflow/python-package.nix
@@ -49,7 +49,7 @@
 , pathspec
 , pendulum
 , psutil
-, pydantic
+, pydantic_1
 , pygments
 , pyjwt
 , python-daemon
@@ -189,7 +189,7 @@ buildPythonPackage rec {
     pathspec
     pendulum
     psutil
-    pydantic
+    pydantic_1
     pygments
     pyjwt
     python-daemon
diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index 02679e43e72f..94e22fe9e5c8 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -64,7 +64,7 @@ buildPythonApplication rec {
     psutil
     psycopg2
     pyasn1
-    pydantic
+    pydantic_1
     pyicu
     pymacaroons
     pynacl
diff --git a/pkgs/servers/search/khoj/default.nix b/pkgs/servers/search/khoj/default.nix
index 058fe91ab765..21c06d2d8fed 100644
--- a/pkgs/servers/search/khoj/default.nix
+++ b/pkgs/servers/search/khoj/default.nix
@@ -58,7 +58,7 @@ python3.pkgs.buildPythonApplication rec {
     numpy
     openai
     pillow
-    pydantic
+    pydantic_1
     pyqt6
     pyyaml
     rich
diff --git a/pkgs/tools/audio/spotdl/default.nix b/pkgs/tools/audio/spotdl/default.nix
index 235ce6af4c3b..c41fa1543a2b 100644
--- a/pkgs/tools/audio/spotdl/default.nix
+++ b/pkgs/tools/audio/spotdl/default.nix
@@ -50,7 +50,7 @@ in python.pkgs.buildPythonApplication rec {
     rapidfuzz
     python-slugify
     uvicorn
-    pydantic
+    pydantic_1
     fastapi
     platformdirs
     pykakasi
diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
index 092901e08c30..9b54c41cc713 100644
--- a/pkgs/tools/inputmethods/input-remapper/default.nix
+++ b/pkgs/tools/inputmethods/input-remapper/default.nix
@@ -11,7 +11,7 @@
 , pygobject3
 , setuptools
 , evdev
-, pydantic
+, pydantic_1
 , pydbus
 , psutil
 , fetchFromGitHub
@@ -112,7 +112,7 @@ in
     pygobject3
     evdev
     pkgconfig
-    pydantic
+    pydantic_1
     pydbus
     gtksourceview4
   ];
diff --git a/pkgs/tools/misc/copier/default.nix b/pkgs/tools/misc/copier/default.nix
index 790af551db29..aa6553f30ba8 100644
--- a/pkgs/tools/misc/copier/default.nix
+++ b/pkgs/tools/misc/copier/default.nix
@@ -35,7 +35,7 @@ python3.pkgs.buildPythonApplication rec {
     packaging
     pathspec
     plumbum
-    pydantic
+    pydantic_1
     pygments
     pyyaml
     pyyaml-include
diff --git a/pkgs/tools/misc/remote-exec/default.nix b/pkgs/tools/misc/remote-exec/default.nix
index afedab81cbd6..557bde26c465 100644
--- a/pkgs/tools/misc/remote-exec/default.nix
+++ b/pkgs/tools/misc/remote-exec/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , buildPythonApplication
 , click
-, pydantic
+, pydantic_1
 , toml
 , watchdog
 , pytestCheckHook
@@ -29,7 +29,7 @@ buildPythonApplication rec {
 
   propagatedBuildInputs = [
     click
-    pydantic
+    pydantic_1
     toml
     watchdog
   ];
diff --git a/pkgs/tools/networking/dd-agent/integrations-core.nix b/pkgs/tools/networking/dd-agent/integrations-core.nix
index 8e0ed84e8a06..47c055428782 100644
--- a/pkgs/tools/networking/dd-agent/integrations-core.nix
+++ b/pkgs/tools/networking/dd-agent/integrations-core.nix
@@ -75,7 +75,7 @@ let
       jellyfish
       prometheus-client
       protobuf
-      pydantic
+      pydantic_1
       python-dateutil
       pyyaml
       requests
diff --git a/pkgs/tools/networking/wtfis/default.nix b/pkgs/tools/networking/wtfis/default.nix
index 06c321d99d6e..b803e02abab7 100644
--- a/pkgs/tools/networking/wtfis/default.nix
+++ b/pkgs/tools/networking/wtfis/default.nix
@@ -26,7 +26,7 @@ in python3.pkgs.buildPythonApplication {
 
   propagatedBuildInputs = [
     python3.pkgs.hatchling
-    python3.pkgs.pydantic
+    python3.pkgs.pydantic_1
     python3.pkgs.rich
     python3.pkgs.shodan
     python3.pkgs.python-dotenv
diff --git a/pkgs/tools/security/deepsecrets/default.nix b/pkgs/tools/security/deepsecrets/default.nix
index 09c8aac926b8..e3d79beae5b0 100644
--- a/pkgs/tools/security/deepsecrets/default.nix
+++ b/pkgs/tools/security/deepsecrets/default.nix
@@ -30,7 +30,7 @@ python3.pkgs.buildPythonApplication rec {
     dotwiz
     mmh3
     ordered-set
-    pydantic
+    pydantic_1
     pygments
     pyyaml
     regex
diff --git a/pkgs/tools/security/flare-floss/default.nix b/pkgs/tools/security/flare-floss/default.nix
index 283c761680b1..1c426e39183f 100644
--- a/pkgs/tools/security/flare-floss/default.nix
+++ b/pkgs/tools/security/flare-floss/default.nix
@@ -49,7 +49,7 @@ py.pkgs.buildPythonPackage rec {
   propagatedBuildInputs = with py.pkgs; [
     halo
     networkx
-    pydantic
+    pydantic_1
     tabulate
     tqdm
     viv-utils
diff --git a/pkgs/tools/security/gallia/default.nix b/pkgs/tools/security/gallia/default.nix
index f0e71f8c9c05..9f15dd1954a4 100644
--- a/pkgs/tools/security/gallia/default.nix
+++ b/pkgs/tools/security/gallia/default.nix
@@ -35,7 +35,7 @@ python3.pkgs.buildPythonApplication rec {
     can
     construct
     msgspec
-    pydantic
+    pydantic_1
     pygit2
     tabulate
     tomli
diff --git a/pkgs/tools/security/stacs/default.nix b/pkgs/tools/security/stacs/default.nix
index 672cd082849c..205d85f0622e 100644
--- a/pkgs/tools/security/stacs/default.nix
+++ b/pkgs/tools/security/stacs/default.nix
@@ -20,7 +20,7 @@ python3.pkgs.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3.pkgs; [
     click
-    pydantic
+    pydantic_1
     typing-extensions
     yara-python
   ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9b7d6f06d04c..58eea03b7c0e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8689,6 +8689,8 @@ self: super: with self; {
 
   pydantic = callPackage ../development/python-modules/pydantic { };
 
+  pydantic_1 = callPackage ../development/python-modules/pydantic_1 { };
+
   pydantic-core = callPackage ../development/python-modules/pydantic-core { };
 
   pydantic-scim = callPackage ../development/python-modules/pydantic-scim { };
