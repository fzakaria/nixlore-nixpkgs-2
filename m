From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dlang-dfmt: init at 0.15.2
Date: Sat, 07 Oct 2023 18:52:34 +0000
Message-ID: <259614.patch.8fb2a62f6ca0@nixpkgs.nixlore.dev>
In-Reply-To: <259614@nixpkgs.nixlore.dev>
References: <259614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259614/commits/8fb2a62f6ca0f59f132b51ebecbfc52e4d4d1749
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dlang-dfmt/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/dl/dlang-dfmt/package.nix

diff --git a/pkgs/by-name/dl/dlang-dfmt/package.nix b/pkgs/by-name/dl/dlang-dfmt/package.nix
new file mode 100644
index 000000000000..2c15a2a105f0
--- /dev/null
+++ b/pkgs/by-name/dl/dlang-dfmt/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ldc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dlang-dfmt";
+  version = "0.15.2";
+
+  src = fetchFromGitHub {
+    owner = "dlang-community";
+    repo = "dfmt";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-9bLoTC88Y/Ud5+iIDPGxjsy5j0Ifk02E9vWcwiGQM+E=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ ldc ];
+
+  buildFlags = [ "ldc" ];
+
+  preBuild = ''
+    mkdir bin
+    echo ${finalAttrs.version} >bin/githash.txt
+  '';
+
+  installFlags = [
+    "DESTDIR=$(out)"
+    "PREFIX=/"
+  ];
+
+  meta = {
+    description = "Formatter for D source code";
+    homepage = "https://github.com/dlang-community/dfmt";
+    license = lib.licenses.boost;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ jtbx ];
+  };
+})
