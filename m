From: "andr-ec" <andre@carrera.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nhost: init at 1.5.2
Date: Tue, 01 Aug 2023 06:53:29 +0000
Message-ID: <246506.patch.6826ce07fa4b@nixpkgs.nixlore.dev>
In-Reply-To: <246506@nixpkgs.nixlore.dev>
References: <246506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246506/commits/6826ce07fa4be6809ed6afc8bcdc018f63fcab39
X-GitHub-Login: andr-ec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nhost/default.nix | 29 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/web/nhost/default.nix

diff --git a/pkgs/development/web/nhost/default.nix b/pkgs/development/web/nhost/default.nix
new file mode 100644
index 000000000000..8d7d9c48b834
--- /dev/null
+++ b/pkgs/development/web/nhost/default.nix
@@ -0,0 +1,29 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+}:
+
+buildGoModule rec {
+  pname = "nhost";
+  version = "1.5.2";
+
+  src = fetchFromGitHub {
+    owner = "nhost";
+    repo = "cli";
+    rev = "v${version}";
+    sha256 = "sha256-mjhNZwbYc5RKxDBMmXCllKhHNJYwau5rQABUjKYIkf0=";
+  };
+
+  vendorSha256 = null;
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/nhost
+  '';
+
+  meta = with lib; {
+    description = "The Nhost CLI is used to get a local development environment.";
+    homepage = "https://github.com/nhost/cli";
+    license = licenses.mit;
+    maintainers = with maintainers; [ andr-ec ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a9362c02dcf..1d7f177aa3db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10818,6 +10818,8 @@ with pkgs;
 
   netlify-cli = callPackage ../development/web/netlify-cli { };
 
+  nhost = callPackage ../development/web/nhost { };
+
   netpbm = callPackage ../tools/graphics/netpbm { };
 
   netproc = callPackage ../tools/networking/netproc { };
