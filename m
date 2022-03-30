From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm: init at 1.1.0-alpha.7
Date: Wed, 30 Mar 2022 03:30:31 +0000
Message-ID: <166358.patch.8adb62d35137@nixpkgs.nixlore.dev>
In-Reply-To: <166358@nixpkgs.nixlore.dev>
References: <166358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166358/commits/8adb62d35137cccb77c9021d54b7cc64e5dd8712
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/kanidm/default.nix | 54 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/servers/kanidm/default.nix

diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
new file mode 100644
index 000000000000..709b59d481d0
--- /dev/null
+++ b/pkgs/servers/kanidm/default.nix
@@ -0,0 +1,54 @@
+{ lib, fetchFromGitHub, rustPlatform, openssl, pam, pkg-config, sqlite, udev }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "kanidm";
+  version = "1.1.0-alpha.7";
+
+  src = fetchFromGitHub {
+    owner = "kanidm";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-C+ITINRQLJjC8sL2PKvnnHHdLQ3y5OWz0wNMDfmn2vw=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl pam sqlite udev ];
+
+  KANIDM_BUILD_PROFILE = "nixpkgs_profile";
+
+  preBuild = ''
+    cat > ./profiles/nixpkgs_profile.toml <<EOF
+      web_ui_pkg_path = "${placeholder "out"}/share/webui/pkg"
+      # Valid options are none, native, x86_64_v1, x86_64_v3
+      cpu_flags = "none"
+    EOF
+  '';
+
+  cargoBuildFlags = [
+    # Only package things we care about, i.e. don't package orca (load testing tool)
+    # https://github.com/kanidm/kanidm/blob/5cb429904df2ad21a5a97037ce9197f03d8eb470/Cargo.toml#L7-L20
+    # This sequence of packages gets 100% of the kanidm commands, and no orca, at the time of writing
+    "--package" "kanidm"
+    "--package" "kanidm_tools"
+    "--package" "kanidm_unix_int"
+  ];
+
+  cargoSha256 = "sha256-Cm3gNm3amUsJxDPsXDsGr+lFnN+H6XzIp4UmiUIdofM=";
+
+  postInstall = ''
+    mkdir -p $out/share/webui/
+    cp --recursive ./kanidmd_web_ui/pkg $out/share/webui/pkg
+  '';
+
+  preCheck = ''
+    # Use the default build profile so the tests can find the web ui
+    unset KANIDM_BUILD_PROFILE
+  '';
+
+  meta = with lib; {
+    description = "A simple, secure and fast identity management platform ";
+    license = with licenses; [ mpl20 ];
+    maintainers = with maintainers; [ euank ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80f72e7f81d7..6f6ec6122e8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21526,6 +21526,8 @@ with pkgs;
 
   keycloak = callPackage ../servers/keycloak { };
 
+  kanidm = callPackage ../servers/kanidm { };
+
   knot-dns = callPackage ../servers/dns/knot-dns { };
   knot-resolver = callPackage ../servers/dns/knot-resolver { };
 
