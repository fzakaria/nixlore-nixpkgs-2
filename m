From: "Airradda" <git@airradda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] stash-bin: init at 0.18.0
Date: Thu, 12 Jan 2023 04:57:51 +0000
Message-ID: <210307.patch.d031d45256df@nixpkgs.nixlore.dev>
In-Reply-To: <210307@nixpkgs.nixlore.dev>
References: <210307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210307/commits/d031d45256df80aa12d76f9556201f030a4392ce
X-GitHub-Login: Airradda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/stash-bin/default.nix | 85 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/servers/stash-bin/default.nix

diff --git a/pkgs/servers/stash-bin/default.nix b/pkgs/servers/stash-bin/default.nix
new file mode 100644
index 000000000000..bbe4ba22b442
--- /dev/null
+++ b/pkgs/servers/stash-bin/default.nix
@@ -0,0 +1,85 @@
+{ pkgs
+, lib
+, stdenv
+, fetchurl
+, autoPatchelfHook
+, openssl
+, ffmpeg
+, sqlite
+, makeWrapper
+}:
+
+let
+  version = "0.18.0";
+
+  platforms = {
+    aarch64-darwin = {
+      name = "macos-applesilicon";
+      sha256 = "sha256-UehAXV6aUNTkoymDmh7qSY+uuqLhkgzjL2TPYsZrNUs=";
+    };
+    aarch64-linux = {
+      name = "linux-arm64v8";
+      sha256 = "sha256-us5TJ0fajhi81HRQ7hI8bvh/KRKcXlNoXLQRxGqpbt8=";
+    };
+    armv6l-linux = {
+      name = "linux-arm32v6";
+      sha256 = "sha256-97EQHNFAzCfBA1uI593M+eyIomU1BUgRWiXpKTEWckw=";
+    };
+    armv7l-linux = {
+      name = "linux-arm32v7";
+      sha256 = "sha256-y/yhgzids6TJ4CxqJa3OtDjbeWUB0jaXqS9skLb9oYg=";
+    };
+    x86_64-darwin = {
+      name = "macos-intel";
+      sha256 = "sha256-iR4s+aI8rwLjDtEHEgsiB3tgAxTMMEcUNcF4bwUv1yI=";
+    };
+    x86_64-linux = {
+      name = "linux";
+      sha256 = "sha256-05upB7EaqIWGFd24QQOTLxzL8OC+HAvH9P5dZyjDZ3U=";
+    };
+  };
+
+  plat =
+    if (lib.hasAttrByPath [ stdenv.hostPlatform.system ] platforms)
+    then platforms.${stdenv.hostPlatform.system}
+    else throw "Unsupported architecture: ${stdenv.hostPlatform.system}";
+in
+stdenv.mkDerivation rec {
+  inherit version;
+
+  name = "stash-bin";
+
+  executable = fetchurl {
+    inherit (plat) sha256;
+    url = "https://github.com/stashapp/stash/releases/download/v${version}/stash-${plat.name}";
+    executable = true;
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    ffmpeg
+    openssl
+    sqlite
+    makeWrapper
+    (pkgs.python3.withPackages (p: with p; [ requests configparser progressbar cloudscraper ]))
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    makeWrapper "${executable}" "$out/bin/stash" \
+      --prefix PATH ":" "${lib.makeBinPath [ ffmpeg ]}"
+  '';
+
+  meta = with lib; {
+    description = "An organizer for your porn, written in Go";
+    license = licenses.agpl3Plus;
+    homepage = "https://stashapp.cc";
+    maintainers = with lib.maintainers; [ airradda ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f50f92d1994d..ac59fca0fb72 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38495,4 +38495,6 @@ with pkgs;
   tuner = callPackage ../applications/audio/tuner { };
 
   jfrog-cli = callPackage ../tools/misc/jfrog-cli { };
+
+  stash-bin = callPackage ../servers/stash-bin { };
 }
