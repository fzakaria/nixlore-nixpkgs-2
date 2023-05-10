From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] secretive: init at 2.3.0
Date: Wed, 10 May 2023 07:43:19 +0000
Message-ID: <231030.patch.c223224566e2@nixpkgs.nixlore.dev>
In-Reply-To: <231030@nixpkgs.nixlore.dev>
References: <231030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231030/commits/c223224566e26a15ee268ccee9d179c62dfb8e92
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/secretive/default.nix | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/secretive/default.nix

diff --git a/pkgs/os-specific/darwin/secretive/default.nix b/pkgs/os-specific/darwin/secretive/default.nix
new file mode 100644
index 000000000000..9dc1cfa57db7
--- /dev/null
+++ b/pkgs/os-specific/darwin/secretive/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, fetchzip
+, stdenvNoCC
+, makeWrapper
+
+, testers
+, secretive
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "secretive";
+  version = "2.3.0";
+
+  src = fetchzip {
+    url = "https://github.com/maxgoedjen/secretive/releases/download/v${version}/Secretive.zip";
+    sha256 = "sha256-ohJNo2XAvT0yfMs06QidDhTa5M6r8BkYYN4HVDU5KYU=";
+    stripRoot = false;
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{Applications,bin}
+    cp -r ./Secretive.app $out/Applications
+
+    makeWrapper $out/Applications/Secretive.app/Contents/MacOS/Secretive $out/bin/Secretive
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests.codesign = testers.testDarwinCodesign {
+      package = secretive;
+      path = "Applications/Secretive.app";
+      requireNotarization = true;
+      teamId = "Z72PRUAWF6";
+    };
+  };
+
+  meta = with lib; {
+    description = "Store and manage SSH keys in the Secure Enclave";
+    homepage = "https://github.com/maxgoedjen/secretive";
+    changelog = "https://github.com/maxgoedjen/secretive/releases/tag/v${version}";
+    mainProgram = "Secretive";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ zhaofengli ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbca18144b4e..cdf6ddd43a3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12085,6 +12085,8 @@ with pkgs;
 
   sdl-jstest = callPackage ../tools/misc/sdl-jstest { };
 
+  secretive = callPackage ../os-specific/darwin/secretive { };
+
   senpai = callPackage ../applications/networking/irc/senpai { };
 
   skim = callPackage ../tools/misc/skim { };
