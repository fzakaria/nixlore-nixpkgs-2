From: "Colin Arnott" <colin@urandom.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allmark: init at 0.10.0
Date: Mon, 26 Dec 2022 02:06:06 +0000
Message-ID: <207781.patch.28354ec5d1d9@nixpkgs.nixlore.dev>
In-Reply-To: <207781@nixpkgs.nixlore.dev>
References: <207781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207781/commits/28354ec5d1d97494982d1b2405b50911173c3aaf
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are using buildGoPackage, because upstream is not a module: see
andreaskoch/allmark#36.

Fixes #206256
---
 pkgs/servers/allmark/default.nix | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/servers/allmark/default.nix

diff --git a/pkgs/servers/allmark/default.nix b/pkgs/servers/allmark/default.nix
new file mode 100644
index 000000000000..439e064b2aff
--- /dev/null
+++ b/pkgs/servers/allmark/default.nix
@@ -0,0 +1,27 @@
+{ buildGoPackage, fetchFromGitHub, lib }:
+
+buildGoPackage rec {
+  pname = "allmark";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "andreaskoch";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-JfNn/e+cSq1pkeXs7A2dMsyhwOnh7x2bwm6dv6NOjLU=";
+  };
+
+  goPackagePath = "github.com/andreaskoch/allmark";
+
+  postInstall = ''
+    mv $out/bin/{cli,allmark}
+  '';
+
+  meta = with lib; {
+    description = "A cross-platform markdown web server";
+    homepage = "https://allmark.io";
+    changelog = "https://github.com/andreaskoch/allmark/-/releases/v${version}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ urandom ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b260e9ac45a..b9d91b5a0f3d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23679,6 +23679,8 @@ with pkgs;
 
   alerta-server = callPackage ../servers/monitoring/alerta { };
 
+  allmark = callPackage ../servers/allmark {};
+
   alps = callPackage ../servers/alps { };
 
   apache-directory-server = callPackage ../servers/ldap/apache-directory-server {};
