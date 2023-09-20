From: "Cheng Shao" <terrorjack@type.dance>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zing: init at 24.03.0.0
Date: Wed, 20 Sep 2023 20:07:39 +0000
Message-ID: <256354.patch.d55405bc6f6f@nixpkgs.nixlore.dev>
In-Reply-To: <256354@nixpkgs.nixlore.dev>
References: <256354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256354/commits/d55405bc6f6f7fe4f5f55b6b77b2af8b6fdcedbc
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zing/11.nix     | 21 ++++++
 pkgs/development/compilers/zing/17.nix     | 21 ++++++
 pkgs/development/compilers/zing/21.nix     | 21 ++++++
 pkgs/development/compilers/zing/8.nix      | 21 ++++++
 pkgs/development/compilers/zing/common.nix | 77 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  6 ++
 6 files changed, 167 insertions(+)
 create mode 100644 pkgs/development/compilers/zing/11.nix
 create mode 100644 pkgs/development/compilers/zing/17.nix
 create mode 100644 pkgs/development/compilers/zing/21.nix
 create mode 100644 pkgs/development/compilers/zing/8.nix
 create mode 100644 pkgs/development/compilers/zing/common.nix

diff --git a/pkgs/development/compilers/zing/11.nix b/pkgs/development/compilers/zing/11.nix
new file mode 100644
index 000000000000..e494044e5ad7
--- /dev/null
+++ b/pkgs/development/compilers/zing/11.nix
@@ -0,0 +1,21 @@
+{ callPackage }:
+callPackage ./common.nix {
+  dists = {
+    aarch64-linux = {
+      version = "24.03.0.0";
+      jdkVersion = "11.0.22";
+      url =
+        "https://cdn.azul.com/zing-zvm/ZVM24.03.0.0/zing24.03.0.0-4-jdk11.0.22-linux_aarch64.tar.gz";
+      hash =
+        "sha512-m9CYtzktcXQUXxJ27XJnkltIss6TvS4KvhHRanAGA1SRhOZIyqrNrKzFZ5K7eDuKuapMy8N86Q5U7OBmj/xGGA==";
+    };
+    x86_64-linux = {
+      version = "24.03.0.0";
+      jdkVersion = "11.0.22";
+      url =
+        "https://cdn.azul.com/zing-zvm/ZVM24.03.0.0/zing24.03.0.0-4-jdk11.0.22-linux_x64.tar.gz";
+      hash =
+        "sha512-+Y+3Mc04bdjxploSUUon0A8T8pFpSwYpJjO25fD2c/u6RKEuScN6/ZSTPDPKSan7YhuW8R0aVAcNawRWrBojZw==";
+    };
+  };
+}
diff --git a/pkgs/development/compilers/zing/17.nix b/pkgs/development/compilers/zing/17.nix
new file mode 100644
index 000000000000..ac390f4b06bb
--- /dev/null
+++ b/pkgs/development/compilers/zing/17.nix
@@ -0,0 +1,21 @@
+{ callPackage }:
+callPackage ./common.nix {
+  dists = {
+    aarch64-linux = {
+      version = "24.03.0.0";
+      jdkVersion = "17.0.10";
+      url =
+        "https://cdn.azul.com/zing-zvm/ZVM24.03.0.0/zing24.03.0.0-4-jdk17.0.10-linux_aarch64.tar.gz";
+      hash =
+        "sha512-+SQCN2oLrUvEyFiNqv9WOyaO210tyqoFa1XeMzFQnJnBPGrq0KEH3bBm8HPlqGWk9JG1JKOLO3170hZDVXfxHA==";
+    };
+    x86_64-linux = {
+      version = "24.03.0.0";
+      jdkVersion = "17.0.10";
+      url =
+        "https://cdn.azul.com/zing-zvm/ZVM24.03.0.0/zing24.03.0.0-4-jdk17.0.10-linux_x64.tar.gz";
+      hash =
+        "sha512-yWB+paYvyj5EmSEE5dDKXwMbu+mH/s2DoZoYAdbFhZcABdIsqp76HTd4MmUJPMfGyecjeyvyKjReg9UD83RaJA==";
+    };
+  };
+}
diff --git a/pkgs/development/compilers/zing/21.nix b/pkgs/development/compilers/zing/21.nix
new file mode 100644
index 000000000000..1f51d059a79e
--- /dev/null
+++ b/pkgs/development/compilers/zing/21.nix
@@ -0,0 +1,21 @@
+{ callPackage }:
+callPackage ./common.nix {
+  dists = {
+    aarch64-linux = {
+      version = "24.03.0.0";
+      jdkVersion = "21.0.2";
+      url =
+        "https://cdn.azul.com/zing-zvm/ZVM24.03.0.0/zing24.03.0.0-4-jdk21.0.2-linux_aarch64.tar.gz";
+      hash =
+        "sha512-WN0Zk/LVSINaGEu0Y3/nMaVlsv1S1XJWYiNBQ7r2XAyUk+CRH5v9cN/asKBDJcU2GkMOAgz/ulvWqlkdDWa8RQ==";
+    };
+    x86_64-linux = {
+      version = "24.03.0.0";
+      jdkVersion = "21.0.2";
+      url =
+        "https://cdn.azul.com/zing-zvm/ZVM24.03.0.0/zing24.03.0.0-4-jdk21.0.2-linux_x64.tar.gz";
+      hash =
+        "sha512-wbdjYccAUBVyjI7QWZAL6QfwsS2J+sW2eTF1pGYGZSv8IUi+tosrMnZwgl8KLRGNh3RrWmse40Iapn++HTMHGQ==";
+    };
+  };
+}
diff --git a/pkgs/development/compilers/zing/8.nix b/pkgs/development/compilers/zing/8.nix
new file mode 100644
index 000000000000..039f50782257
--- /dev/null
+++ b/pkgs/development/compilers/zing/8.nix
@@ -0,0 +1,21 @@
+{ callPackage }:
+callPackage ./common.nix {
+  dists = {
+    aarch64-linux = {
+      version = "24.03.0.0";
+      jdkVersion = "8.0.402";
+      url =
+        "https://cdn.azul.com/zing-zvm/ZVM24.03.0.0/zing24.03.0.0-4-jdk8.0.402-linux_aarch64.tar.gz";
+      hash =
+        "sha512-57WS7wGmX5Orcklko4expMgCQq/6rQhw5DTPmpJIcNcn01TX0eR3P3uQgQ2CzAHjCbkpBdyfQ3PdDb7qepc2bQ==";
+    };
+    x86_64-linux = {
+      version = "24.03.0.0";
+      jdkVersion = "8.0.402";
+      url =
+        "https://cdn.azul.com/zing-zvm/ZVM24.03.0.0/zing24.03.0.0-4-jdk8.0.402-linux_x64.tar.gz";
+      hash =
+        "sha512-Y1KguQ9OePTm+KWbhXVf/VhARwm8WX4jccsXEz6jDtyeJbyM26iRpVutAWnvQvW/K37vBT2ppyzUDqeZHKFJtw==";
+    };
+  };
+}
diff --git a/pkgs/development/compilers/zing/common.nix b/pkgs/development/compilers/zing/common.nix
new file mode 100644
index 000000000000..d6995a7e6614
--- /dev/null
+++ b/pkgs/development/compilers/zing/common.nix
@@ -0,0 +1,77 @@
+{ alsa-lib
+, autoPatchelfHook
+, dists
+, fetchzip
+, lib
+, setJavaClassPath
+, stdenv
+, stdenvNoCC
+, xorg
+, zlib
+,
+}:
+let dist = dists.${stdenv.hostPlatform.system};
+in stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "zing";
+  inherit (dist) version jdkVersion;
+
+  src = fetchzip { inherit (dist) url hash; };
+
+  buildInputs = [ alsa-lib stdenv.cc.cc.lib xorg.libXrender xorg.libXtst zlib ];
+  nativeBuildInputs = [ autoPatchelfHook ];
+  propagatedBuildInputs = [ setJavaClassPath ];
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -R ./ $out
+
+    ln -s $out/include/linux/*_md.h $out/include
+
+    mkdir -p $out/nix-support
+    cat <<EOF > $out/nix-support/setup-hook
+    if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
+    EOF
+
+    runHook postInstall
+  '';
+
+  helloWorldJava = ''
+    public class HelloWorld {
+      public static void main(String[] args) {
+        System.out.println("Hello World");
+      }
+    }
+  '';
+  passAsFile = [ "helloWorldJava" ];
+
+  doInstallCheck = stdenvNoCC.buildPlatform.system
+    == stdenvNoCC.hostPlatform.system;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    pushd "$(mktemp -d)"
+
+    cp "$helloWorldJavaPath" HelloWorld.java
+    $out/bin/javac HelloWorld.java
+    $out/bin/java HelloWorld | grep "Hello World"
+
+    popd
+
+    runHook postInstallCheck
+  '';
+
+  strictDeps = true;
+
+  meta = with lib; {
+    homepage = "https://www.azul.com/products/prime";
+    changelog = "https://docs.azul.com/prime/release-notes";
+    downloadPage = "https://www.azul.com/downloads/#prime";
+    description = "High performance JVM implementation with low GC pause time";
+    sourceProvenance = with sourceTypes; [ binaryBytecode binaryNativeCode ];
+    license = licenses.unfree;
+    platforms = lib.attrNames dists;
+    maintainers = with maintainers; [ terrorjack ];
+    mainProgram = "java";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 434d2c405a39..380049158f36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17235,6 +17235,12 @@ with pkgs;
   zulu21 = callPackage ../development/compilers/zulu/21.nix { };
   zulu = zulu21;
 
+  zing8 = callPackage ../development/compilers/zing/8.nix { };
+  zing11 = callPackage ../development/compilers/zing/11.nix { };
+  zing17 = callPackage ../development/compilers/zing/17.nix { };
+  zing21 = callPackage ../development/compilers/zing/21.nix { };
+  zing = zing21;
+
   ### DEVELOPMENT / INTERPRETERS
 
   acl2 = callPackage ../development/interpreters/acl2 { };
