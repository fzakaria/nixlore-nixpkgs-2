From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stone: init at 2.4
Date: Sat, 08 Jul 2023 02:51:32 +0000
Message-ID: <242169.patch.049776a99cc1@nixpkgs.nixlore.dev>
In-Reply-To: <242169@nixpkgs.nixlore.dev>
References: <242169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242169/commits/049776a99cc177269e1f00a6d2baad4565030a05
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/stone/default.nix  | 33 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/servers/stone/default.nix

diff --git a/pkgs/servers/stone/default.nix b/pkgs/servers/stone/default.nix
new file mode 100644
index 000000000000..65ddb92da7a1
--- /dev/null
+++ b/pkgs/servers/stone/default.nix
@@ -0,0 +1,33 @@
+{ stdenv
+, lib
+, fetchurl
+, openssl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "stone";
+  version = "2.4";
+
+  src = fetchurl {
+    url = "http://www.gcd.org/sengoku/stone/stone-${version}.tar.gz";
+    hash = "sha256-1dwa9uxdpQPypAs98/4ZqPv5085pa49G9NU9KsjY628=";
+  };
+
+  buildInputs = [ openssl ];
+
+  makeFlags = [ "linux-ssl" ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 stone -t $out/bin
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A TCP/IP repeater in the application layer";
+    homepage = "http://www.gcd.org/sengoku/stone/";
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ corngood ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41438b17e46f..5927df0adf39 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26696,6 +26696,8 @@ with pkgs;
 
   static-web-server = callPackage ../servers/static-web-server { };
 
+  stone = callPackage ../servers/stone { };
+
   storm = callPackage ../servers/computing/storm { };
 
   surrealdb = callPackage ../servers/nosql/surrealdb {
