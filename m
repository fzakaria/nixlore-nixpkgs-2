From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noseyparker: init at 0.11.0
Date: Sat, 07 Jan 2023 04:39:12 +0000
Message-ID: <209415.patch.2d84baa90cb2@nixpkgs.nixlore.dev>
In-Reply-To: <209415@nixpkgs.nixlore.dev>
References: <209415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209415/commits/2d84baa90cb270034ccec9b5e29c0fb9b2a9f89e
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/noseyparker/default.nix | 35 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/security/noseyparker/default.nix

diff --git a/pkgs/tools/security/noseyparker/default.nix b/pkgs/tools/security/noseyparker/default.nix
new file mode 100644
index 000000000000..4688393e926a
--- /dev/null
+++ b/pkgs/tools/security/noseyparker/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, cmake
+, openssl
+, pkg-config
+, hyperscan
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "noseyparker";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "praetorian-inc";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-7hDrHYxVKduQl3kpLUHEXDPKTz1B74GjxKC5XEPYEmc=";
+  };
+
+  cargoSha256 = "sha256-JNpTt+Oar/090FyJbUo8MYBJuXKLOIfcm6kJIIgsKyo=";
+
+  OPENSSL_NO_VENDOR = 1;
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ openssl hyperscan ];
+
+  meta = with lib; {
+    description = "A command-line program that finds secrets and sensitive information in textual data and Git history";
+    homepage = "https://github.com/praetorian-inc/noseyparker";
+    changelog = "https://github.com/praetorian-inc/noseyparker/blob/v${version}/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4469b008c135..5d78dd590a46 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24286,6 +24286,8 @@ with pkgs;
 
   nix-tour = callPackage ../applications/misc/nix-tour {};
 
+  noseyparker = callPackage ../tools/security/noseyparker { };
+
   nosqli = callPackage ../tools/security/nosqli { };
 
   nsd = callPackage ../servers/dns/nsd (config.nsd or {});
