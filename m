From: "April John" <aprl@acab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sharkey: init at 2023.9.1.beta5
Date: Sun, 08 Oct 2023 19:44:24 +0000
Message-ID: <259829.patch.d90ae23af91a@nixpkgs.nixlore.dev>
In-Reply-To: <259829@nixpkgs.nixlore.dev>
References: <259829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259829/commits/d90ae23af91af97d38ff22ec4b19743fbea9049f
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial binary build for Sharkey.
Building from source is currently too difficult,
as that would require us to utilize pnpm,
which manages packages in a unreproducible way at the moment.
---
 pkgs/servers/sharkey/default.nix | 56 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/servers/sharkey/default.nix

diff --git a/pkgs/servers/sharkey/default.nix b/pkgs/servers/sharkey/default.nix
new file mode 100644
index 000000000000..02ff2c6206e3
--- /dev/null
+++ b/pkgs/servers/sharkey/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, stdenv
+, fetchurl
+, autoPatchelfHook
+, nodejs
+, nodePackages
+, python3
+, glib
+, glibc
+, vips
+, musl
+}:
+stdenv.mkDerivation rec {
+  pname = "sharkey";
+  version = "2023.9.1.beta5";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    nodejs
+    nodePackages.pnpm
+    python3
+  ];
+
+  buildInputs = [
+    glib
+    vips
+    glibc
+    musl
+  ];
+
+  src = fetchurl {
+    url = "https://github.com/transfem-org/Sharkey/releases/download/${version}/sharkey-linux-x64.tar.gz";
+    hash = "sha256-JxaeL/uaRifVUKFiMB584+AMQXePEhPFNgDmAldmeQ8=";
+  };
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    mkdir -p $out/packages/frontend
+    ln -s /var/lib/sharkey $out/files
+    ln -s /run/sharkey $out/.config
+    cp -r locales fluent-emojis misskey-assets node_modules built $out
+    cp -r packages/backend $out/packages/backend
+    cp -r packages/frontend/assets $out/packages/frontend/assets
+  '';
+
+  meta = with lib; {
+    description = "A Sharkish microblogging platform";
+    homepage = "https://joinsharkey.org";
+    platforms = platforms.linux;
+    architectures = [ "amd64" ];
+    changelog = "https://github.com/transfem-org/Sharkey/releases/tag/${version}";
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ aprl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c527c613c979..46f44b1edbce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27024,6 +27024,8 @@ with pkgs;
 
   quark = callPackage ../servers/http/quark { };
 
+  sharkey = callPackage ../servers/sharkey { };
+
   soft-serve = callPackage ../servers/soft-serve { };
 
   sympa = callPackage ../servers/mail/sympa { };
