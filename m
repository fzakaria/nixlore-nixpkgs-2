From: "scalavision" <scalavision@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cerebral-debugger: init at 3.1.0
Date: Fri, 06 Nov 2020 17:14:08 +0000
Message-ID: <103027.patch.4e2edcd72800@nixpkgs.nixlore.dev>
In-Reply-To: <103027@nixpkgs.nixlore.dev>
References: <103027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103027/commits/4e2edcd728006f2527809987dba93eb11a91f6ff
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/cerebral-debugger/default.nix | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/cerebral-debugger/default.nix

diff --git a/pkgs/development/cerebral-debugger/default.nix b/pkgs/development/cerebral-debugger/default.nix
new file mode 100644
index 000000000000..1089ca756da1
--- /dev/null
+++ b/pkgs/development/cerebral-debugger/default.nix
@@ -0,0 +1,54 @@
+{ stdenv
+, fetchurl
+, makeWrapper
+, electron_4
+}:
+
+stdenv.mkDerivation rec {
+
+  pname = "cerebral-debugger";
+  version = "3.1.0";
+
+  src = fetchurl {
+    url = "https://github.com/cerebral/cerebral-debugger/releases/download/v${version}/cerebral-debugger-${version}.tar.gz";
+    sha256 = "0s4wlbcx1kjrpqkb8a8pljjiylq99s6a80ibr03lkq5r4rw2nw58";
+  };
+
+  dontBuild = true;
+  dontStrip = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ electron_4 ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/opt/${pname}}
+    cp -r resources $out/opt/${pname}
+    cp -r locales $out/opt/${pname}
+    mv resources/app.asar $out/opt/${pname}
+
+    makeWrapper ${electron_4}/bin/electron $out/bin/${pname} \
+      --add-flags $out/opt/${pname}/app.asar
+
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Powerful development tool for Cerebral";
+    longDescription = ''
+      Cerebral is a javascript library, which goal is to support
+      building gui's using declarative code. The concept is built
+      around storing, rendering and updating states. In this regard,
+      it is almost impossible to develop using this library without also
+      having cerebral-debugger available. The Cerebral Debugger makes it
+      easy to trace all state changes over time, and to see the state value
+      at any particular time.
+    '';
+    homepage = "https://github.com/cerebral/cerebral-debugger";
+    license = licenses.mit;
+    maintainers = with maintainers; [ scalavision ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e83fdf3eba0..eb4ffe1161fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -947,6 +947,8 @@ in
 
   cconv = callPackage ../tools/text/cconv { };
 
+  cerebral-debugger = callPackage ../development/cerebral-debugger { };
+
   go-check = callPackage ../development/tools/check { };
 
   chkcrontab = callPackage ../tools/admin/chkcrontab { };
