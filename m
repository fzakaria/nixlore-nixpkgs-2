From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python310Packages.aiomisc: init at 16.2
Date: Thu, 22 Sep 2022 23:21:44 +0000
Message-ID: <192505.patch.4dae2933ba14@nixpkgs.nixlore.dev>
In-Reply-To: <192505@nixpkgs.nixlore.dev>
References: <192505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192505/commits/4dae2933ba146d447b9178920e7c9a5b33103664
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiomisc/default.nix        | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiomisc/default.nix

diff --git a/pkgs/development/python-modules/aiomisc/default.nix b/pkgs/development/python-modules/aiomisc/default.nix
new file mode 100644
index 000000000000..d1fd33eb618e
--- /dev/null
+++ b/pkgs/development/python-modules/aiomisc/default.nix
@@ -0,0 +1,88 @@
+{ lib
+, aiocontextvars
+  #, aiocarbon
+, aiohttp
+  #, aiohttp-asgi
+, async-timeout
+, buildPythonPackage
+, colorlog
+, croniter
+, fastapi
+, fetchFromGitHub
+, logging-journald
+, pytestCheckHook
+, pythonOlder
+, raven
+  #, raven-aiohttp
+, setproctitle
+, uvloop
+}:
+
+buildPythonPackage rec {
+  pname = "aiomisc";
+  version = "16.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "aiokitchen";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-wxm7MrFHZ7TrUGw5w7iLWs1olU8ZmJmJ7M/BZ6Nf0fU=";
+  };
+
+  propagatedBuildInputs = [
+    colorlog
+    logging-journald
+  ];
+
+  checkInputs = [
+    aiocontextvars
+    async-timeout
+    fastapi
+    pytestCheckHook
+    raven
+    setproctitle
+  ] ++ passthru.optional-dependencies.aiohttp
+  ++ passthru.optional-dependencies.cron
+  ++ passthru.optional-dependencies.uvloop;
+
+  passthru.optional-dependencies = {
+    aiohttp = [
+      aiohttp
+    ];
+    #asgi = [
+    #  aiohttp-asgi
+    #];
+    cron = [
+      croniter
+    ];
+    #carbon = [
+    #  aiocarbon
+    #];
+    #raven = [
+    #  raven-aiohttp
+    #];
+    uvloop = [
+      uvloop
+    ];
+  };
+
+  pythonImportsCheck = [
+    "aiomisc"
+  ];
+
+  disabledTestPaths = [
+    # Dependencies are not available at the moment
+    "tests/test_entrypoint.py"
+    "tests/test_raven_service.py"
+  ];
+
+  meta = with lib; {
+    description = "Miscellaneous utils for asyncio";
+    homepage = "https://github.com/aiokitchen/aiomisc";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5e37154f2217..c569daddacbd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -374,6 +374,8 @@ in {
 
   aiolyric = callPackage ../development/python-modules/aiolyric { };
 
+  aiomisc = callPackage ../development/python-modules/aiomisc { };
+
   aiomodernforms = callPackage ../development/python-modules/aiomodernforms { };
 
   aiomultiprocess = callPackage ../development/python-modules/aiomultiprocess { };
