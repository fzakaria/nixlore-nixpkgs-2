From: "Albin Parou" <albin.parou@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] restish: init package at 0.14.0
Date: Tue, 13 Sep 2022 17:24:41 +0000
Message-ID: <191094.patch.746da8ef6af3@nixpkgs.nixlore.dev>
In-Reply-To: <191094@nixpkgs.nixlore.dev>
References: <191094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191094/commits/746da8ef6af3c5f19c9dc53b2b5a51dadb088d6b
X-GitHub-Login: Fumesover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/restish/default.nix | 30 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/misc/restish/default.nix

diff --git a/pkgs/applications/misc/restish/default.nix b/pkgs/applications/misc/restish/default.nix
new file mode 100644
index 000000000000..c80b3740d4d6
--- /dev/null
+++ b/pkgs/applications/misc/restish/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "restish";
+  version = "0.14.0";
+
+  src = fetchFromGitHub {
+    rev = "v${version}";
+    owner = "danielgtaylor";
+    repo = pname;
+    sha256 = "sha256-AzZwu9NjRRxBu4RCa8Pzi4yg6g1SIiE8V1VC2SqLiKk=";
+  };
+
+  vendorSha256 = "sha256-NT928HSXWbxeyT4uunKKTjIsIAGTQtZUFh26WA/wH8Q=";
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  meta = with lib; {
+    description = "CLI for interacting with REST-ish HTTP APIs with some nice features built-in";
+    homepage = "https://rest.sh/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fumesover ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8ee970f061f0..83377911d737 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4609,6 +4609,8 @@ with pkgs;
 
   restream = callPackage ../applications/misc/remarkable/restream { };
 
+  restish = callPackage ../applications/misc/restish { };
+
   ropgadget = with python3Packages; toPythonApplication ropgadget;
 
   scour = with python3Packages; toPythonApplication scour;
