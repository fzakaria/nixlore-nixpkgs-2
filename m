From: "Dylan M. Taylor" <dylan@dylanmtaylor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scalr-cli: init at 0.14.5
Date: Mon, 20 Mar 2023 03:21:31 +0000
Message-ID: <222132.patch.6599eca8717f@nixpkgs.nixlore.dev>
In-Reply-To: <222132@nixpkgs.nixlore.dev>
References: <222132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222132/commits/6599eca8717fa84fde54ebf8f0bed44a17cbf3e5
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/scalr-cli/default.nix | 43 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/tools/admin/scalr-cli/default.nix

diff --git a/pkgs/tools/admin/scalr-cli/default.nix b/pkgs/tools/admin/scalr-cli/default.nix
new file mode 100644
index 000000000000..0b6ee340bb39
--- /dev/null
+++ b/pkgs/tools/admin/scalr-cli/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "scalr-cli";
+  version = "0.14.5";
+
+  src = fetchFromGitHub {
+    owner = "Scalr";
+    repo = "scalr-cli";
+    rev = "v${version}";
+    hash = "sha256-X/fZDM1OYw1a0la8os9TFUrl1h5BnO+C40h2XH32vmw=";
+  };
+
+  vendorHash = "sha256-EdDhq6LnxagutxjiOoYElhHVnSKhr/Ekt928gSooPYY=";
+
+  ldflags = [
+    "-s" "-w"
+  ];
+
+  preConfigure = ''
+    # Set the version.
+    substituteInPlace main.go --replace '"0.0.0"' '"${version}"'
+  '';
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/scalr
+  '';
+
+  doCheck = false; # Skip tests as they require creating actual Scalr resources.
+
+  meta = with lib; {
+    description = "A command-line tool that communicates directly with the Scalr API.";
+    homepage = "https://github.com/Scalr/scalr-cli";
+    changelog = "https://github.com/Scalr/scalr-cli/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dylanmtaylor ];
+    mainProgram = "scalr";
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4537502abbe4..304f64b6cc56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25639,6 +25639,8 @@ with pkgs;
 
   sampler = callPackage ../applications/misc/sampler { };
 
+  scalr-cli = callPackage ../tools/admin/scalr-cli { };
+
   shairplay = callPackage ../servers/shairplay { avahi = avahi-compat; };
 
   shairport-sync = callPackage ../servers/shairport-sync { };
