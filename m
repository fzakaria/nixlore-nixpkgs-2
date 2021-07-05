From: "Delan Azabani" <delan@azabani.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] bore: init at 0.3.1
Date: Mon, 05 Jul 2021 03:28:11 +0000
Message-ID: <129295.patch.e116032eec84@nixpkgs.nixlore.dev>
In-Reply-To: <129295@nixpkgs.nixlore.dev>
References: <129295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129295/commits/e116032eec8475b425a89dcfb368f383c6b2292d
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/bore/default.nix | 49 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/tools/networking/bore/default.nix

diff --git a/pkgs/tools/networking/bore/default.nix b/pkgs/tools/networking/bore/default.nix
new file mode 100644
index 000000000000..e44a5d2266fd
--- /dev/null
+++ b/pkgs/tools/networking/bore/default.nix
@@ -0,0 +1,49 @@
+{ lib, stdenv, rustPlatform, fetchFromBitbucket, llvmPackages, darwin, installShellFiles }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "bore";
+  version = "0.3.1";
+
+  src = fetchFromBitbucket {
+    owner = "delan";
+    repo = "nonymous";
+    rev = version;
+    sha256 = "1xa94kqx5j24vb0nfwc4fzmr9pl6lcf2smbxwahv2yhjpl3yjlhz";
+  };
+
+  cargoSha256 = "0qsxvk77s14bxbhw8c9ixmn3glhw2w68wdz9vwcv722g04pfdwap";
+  cargoBuildFlags = "-p ${pname}";
+
+  # FIXME can’t test --all-targets and --doc in a single invocation
+  cargoTestFlags = "--features std --all-targets --workspace";
+
+  nativeBuildInputs = [ installShellFiles ] ++ lib.optional stdenv.isDarwin [
+    llvmPackages.libclang
+  ];
+
+  buildInputs = lib.optional stdenv.isDarwin [
+    darwin.Libsystem
+    darwin.apple_sdk.frameworks.SystemConfiguration
+  ];
+
+  LIBCLANG_PATH="${llvmPackages.libclang.lib}/lib";
+
+  preFixup = ''
+    installManPage $src/bore/doc/bore.1
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    printf '\0\0\0\0\0\0\0\0\0\0\0\0' \
+    | $out/bin/bore --decode \
+    | grep -q ';; NoError #0 Query 0 0 0 0 flags'
+  '';
+
+  meta = with lib; {
+    description = "DNS query tool";
+    homepage = "https://crates.io/crates/bore";
+    license = licenses.isc;
+    maintainers = maintainers.delan;
+    mainProgram = "bore";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8dc90ce81691..1095bbfa794f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3821,6 +3821,8 @@ in
 
   agebox = callPackage ../tools/security/agebox { };
 
+  bore = callPackage ../tools/networking/bore { };
+
   brotli = callPackage ../tools/compression/brotli { };
 
   biosdevname = callPackage ../tools/networking/biosdevname { };
