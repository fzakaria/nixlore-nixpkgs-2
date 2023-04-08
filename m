From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-formatter: init at 7.2.2
Date: Sat, 08 Apr 2023 10:27:02 +0000
Message-ID: <225280.patch.e9694fdaf92a@nixpkgs.nixlore.dev>
In-Reply-To: <225280@nixpkgs.nixlore.dev>
References: <225280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225280/commits/e9694fdaf92a5af891917010b480a28059e32e42
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typescript-formatter/default.nix    | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/tools/typescript-formatter/default.nix

diff --git a/pkgs/development/tools/typescript-formatter/default.nix b/pkgs/development/tools/typescript-formatter/default.nix
new file mode 100644
index 000000000000..e3a57e7f7484
--- /dev/null
+++ b/pkgs/development/tools/typescript-formatter/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+, nix-update-script
+, typescript
+, makeWrapper
+}:
+
+buildNpmPackage rec {
+  pname = "typescript-formatter";
+  version = "7.2.2";
+
+  src = fetchFromGitHub {
+    owner = "vvakame";
+    repo = pname;
+    rev = version;
+    hash = "sha256-CUj6FRN3UnnkCCXbIVOFdMfebZNz7a1r2bcTxjHWJxI=";
+  };
+
+  npmDepsHash = "sha256-okL/dxxZlNwLNAtRd5lkOtgp5kxqit+NtCivgHNrwE0=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/tsfmt" \
+      --prefix NODE_PATH : ${typescript}/lib/node_modules
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "A TypeScript code formatter powered by TypeScript Compiler Service";
+    homepage = "https://github.com/vvakame/typescript-formatter";
+    maintainers = [ maintainers.ocfox ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f0487330181..f5737826c3bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36554,6 +36554,8 @@ with pkgs;
 
   typespeed = callPackage ../games/typespeed { };
 
+  typescript-formatter = callPackage ../development/tools/typescript-formatter { };
+
   uchess = callPackage ../games/uchess { };
 
   ufoai = callPackage ../games/ufoai { };
