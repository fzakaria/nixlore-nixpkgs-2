From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] integrity-scrub: init at 0.6.5
Date: Tue, 28 Dec 2021 22:45:20 +0000
Message-ID: <152517.patch.7265adea9902@nixpkgs.nixlore.dev>
In-Reply-To: <152517@nixpkgs.nixlore.dev>
References: <152517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152517/commits/7265adea99020aa3ff809e679806d817a1026026
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/integrity-scrub/package.nix | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/in/integrity-scrub/package.nix

diff --git a/pkgs/by-name/in/integrity-scrub/package.nix b/pkgs/by-name/in/integrity-scrub/package.nix
new file mode 100644
index 000000000000..3df0878be2c9
--- /dev/null
+++ b/pkgs/by-name/in/integrity-scrub/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "integrity-scrub";
+  version = "0.6.5";
+
+  src = fetchFromGitHub {
+    owner = "illdefined";
+    repo = "integrity-scrub";
+    tag = version;
+    hash = "sha256-oWS6HxdZ8tGeIRGpfHHkNhNdepBjhhdgTjKmxElNPbk=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-3LC3eZNmHG6OFIvQzmvs4BCSX0CVpwaYhZM2H2YoY4M=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  # Requires unstable features
+  env.RUSTC_BOOTSTRAP = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/illdefined/integrity-scrub";
+    description = "Scrub dm-integrity devices";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ mvs ];
+    platforms = lib.platforms.linux;
+  };
+}
