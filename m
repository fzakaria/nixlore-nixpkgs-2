From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/34] phpDocumentor: init at 3.3.1
Date: Sun, 09 Apr 2023 09:56:14 +0000
Message-ID: <225401.patch.a663b683d43a@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401/commits/a663b683d43a4f4d1e94f1f4ef24d6dcfee7acb2
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/phpdocumentor/default.nix      | 43 +++++++++++++++++++
 .../misc/phpdocumentor/support-env-vars.patch | 24 +++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/tools/misc/phpdocumentor/default.nix
 create mode 100644 pkgs/development/tools/misc/phpdocumentor/support-env-vars.patch

diff --git a/pkgs/development/tools/misc/phpdocumentor/default.nix b/pkgs/development/tools/misc/phpdocumentor/default.nix
new file mode 100644
index 000000000000..9fbc663661fd
--- /dev/null
+++ b/pkgs/development/tools/misc/phpdocumentor/default.nix
@@ -0,0 +1,43 @@
+{ lib, fetchFromGitHub, php, makeWrapper }:
+
+php.buildComposerProject (finalAttrs: {
+  pname = "phpDocumentor";
+  version = "3.3.1";
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  src = fetchFromGitHub {
+    owner = "phpDocumentor";
+    repo = "phpDocumentor";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-aJjcfyQFBXBg2GtJOxe9MgRZrYzqVoPaknXyoso+c4M=";
+  };
+
+  vendorHash = "sha256-nqVs7Tr7MAXLT5HvQQ4hBDD0eKoSoLX+m1WlEzXxGGg=";
+
+  patches = [
+    # Backported patch from https://github.com/phpDocumentor/phpDocumentor/pull/3518
+    # Needs to be removed at the next version probably.
+    ./support-env-vars.patch
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    wrapProgram "$out/bin/phpdoc" \
+      --set-default APP_CACHE_DIR /tmp \
+      --set-default APP_LOG_DIR /tmp/log
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "PHP documentation generator";
+    license = lib.licenses.mit;
+    homepage = "https://phpdoc.org";
+    changelog = "https://github.com/phpDocumentor/phpDocumentor/releases/tag/v${finalAttrs.version}";
+    maintainers = lib.teams.php.members;
+  };
+})
diff --git a/pkgs/development/tools/misc/phpdocumentor/support-env-vars.patch b/pkgs/development/tools/misc/phpdocumentor/support-env-vars.patch
new file mode 100644
index 000000000000..019f2c960e55
--- /dev/null
+++ b/pkgs/development/tools/misc/phpdocumentor/support-env-vars.patch
@@ -0,0 +1,24 @@
+diff --git c/src/phpDocumentor/Kernel.php w/src/phpDocumentor/Kernel.php
+index 5707422d..1e8ffe99 100644
+--- c/src/phpDocumentor/Kernel.php
++++ w/src/phpDocumentor/Kernel.php
+@@ -59,11 +59,19 @@ class Kernel extends BaseKernel
+
+     public function getCacheDir(): string
+     {
++        if (isset($_SERVER['APP_CACHE_DIR'])) {
++            return $_SERVER['APP_CACHE_DIR'] . '/' . $this->environment;
++        }
++
+         return $this->getProjectDir() . '/var/cache/' . $this->environment;
+     }
+
+     public function getLogDir(): string
+     {
++        if (isset($_SERVER['APP_LOG_DIR'])) {
++            return $_SERVER['APP_LOG_DIR'];
++        }
++
+         if ($this->isPhar()) {
+             return '/tmp/php-doc/log';
+         }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb3922d0ca02..de2207421c53 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18267,6 +18267,8 @@ with pkgs;
 
   phpbench = callPackage ../development/tools/misc/phpbench { };
 
+  phpdocumentor = callPackage ../development/tools/misc/phpdocumentor { };
+
   phpunit = callPackage ../development/tools/misc/phpunit { };
 
   teller = callPackage ../development/tools/teller { };
