From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] privatebin: init at 1.5.2
Date: Fri, 26 May 2023 19:41:30 +0000
Message-ID: <234287.patch.8944afbcca85@nixpkgs.nixlore.dev>
In-Reply-To: <234287@nixpkgs.nixlore.dev>
References: <234287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234287/commits/8944afbcca8531c970ec3014f17c39cda275168c
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/privatebin/default.nix | 34 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/servers/web-apps/privatebin/default.nix

diff --git a/pkgs/servers/web-apps/privatebin/default.nix b/pkgs/servers/web-apps/privatebin/default.nix
new file mode 100644
index 000000000000..cb25fe13759f
--- /dev/null
+++ b/pkgs/servers/web-apps/privatebin/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "privatebin";
+  version = "1.5.2";
+
+  src = fetchFromGitHub {
+    owner = "PrivateBin";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-DyVZPn10aisrZ42uVnfzJI05r5NS/ueUR/kWOid87RU=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/privatebin
+    cp -ar * $out/share/privatebin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Minimalist, open source online pastebin where the server has zero knowledge of pasted data";
+    changelog = "https://github.com/PrivateBin/PrivateBin/blob/${version}/CHANGELOG.md";
+    license = with licenses; [ libpng gpl2 bsd3 mit cc-by-40 ];
+    homepage = "https://privatebin.info/";
+    platforms = platforms.all;
+    maintainers = with maintainers; [ e1mo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 600ac8e050b2..d59f3fa6f64e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3968,6 +3968,8 @@ with pkgs;
 
   plausible = callPackage ../servers/web-apps/plausible { };
 
+  privatebin = callPackage ../servers/web-apps/privatebin { };
+
   pam-reattach = callPackage ../os-specific/darwin/pam-reattach { };
 
   reattach-to-user-namespace = callPackage ../os-specific/darwin/reattach-to-user-namespace { };
