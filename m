From: =?utf-8?q?Antti_Ker=C3=A4nen?= <detegr@rbx.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusti-cal: init at 1.1.0
Date: Fri, 08 Sep 2023 07:15:51 +0000
Message-ID: <253975.patch.fc4d0f61585c@nixpkgs.nixlore.dev>
In-Reply-To: <253975@nixpkgs.nixlore.dev>
References: <253975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253975/commits/fc4d0f61585c0ccdf7de2ef789d0095d0f0258fc
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusti-cal/package.nix | 31 +++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ru/rusti-cal/package.nix

diff --git a/pkgs/by-name/ru/rusti-cal/package.nix b/pkgs/by-name/ru/rusti-cal/package.nix
new file mode 100644
index 000000000000..3dd368e19257
--- /dev/null
+++ b/pkgs/by-name/ru/rusti-cal/package.nix
@@ -0,0 +1,31 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitHub
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rusti-cal";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "arthurhenrique";
+    repo = "rusti-cal";
+    rev = "v${version}";
+    hash = "sha256-pdsP2nuJh30BzqIyxSQXak/rceA4hI9jBYy1dDVEIvI=";
+  };
+
+  cargoHash = "sha256-5eS+OMaNAVNyDMKFNfb0J0rLsikw2LCXhWk7MS9UV2k=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Foundation
+  ];
+
+  meta = with lib; {
+    description = "Minimal command line calendar, similar to cal";
+    homepage = "https://github.com/arthurhenrique/rusti-cal";
+    license = [ licenses.mit ];
+    maintainers = [ maintainers.detegr ];
+  };
+}
