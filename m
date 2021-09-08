From: "Akshay" <nerdy@peppe.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htmlq: init at 0.2.0
Date: Wed, 08 Sep 2021 05:19:14 +0000
Message-ID: <137067.patch.dd1e432fad47@nixpkgs.nixlore.dev>
In-Reply-To: <137067@nixpkgs.nixlore.dev>
References: <137067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137067/commits/dd1e432fad473d3f72608d4693fa93568057dfe1
X-GitHub-Login: oppiliappan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/htmlq/default.nix | 32 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/tools/htmlq/default.nix

diff --git a/pkgs/development/tools/htmlq/default.nix b/pkgs/development/tools/htmlq/default.nix
new file mode 100644
index 000000000000..1afd2230edbf
--- /dev/null
+++ b/pkgs/development/tools/htmlq/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, fetchpatch
+, fetchFromGitHub
+, rustPlatform
+}:
+let
+  version = "0.2.0";
+  author = "mgdm";
+  pname = "htmlq";
+in
+rustPlatform.buildRustPackage rec {
+  inherit version pname;
+
+  src = fetchFromGitHub {
+    owner = "${author}";
+    repo = "${pname}";
+    rev = "v${version}";
+    hash = "sha256-Q2zjrHKFWowx2yB1cdGxPnNnc8yQJz65HaX0yIqbHks=";
+  };
+
+  cargoSha256 = "sha256-pPtKPVSdEtEPmQPpNRJ4uyguDRAW0YvKgdUw5OAtbjA=";
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Like jq, but for HTML";
+    homepage = "https://github.com/${author}/${pname}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nerdypepper ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd2a6f1d5805..8876fd125c12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5978,6 +5978,8 @@ with pkgs;
 
   html-proofer = callPackage ../tools/misc/html-proofer { };
 
+  htmlq = callPackage ../development/tools/htmlq { };
+
   htpdate = callPackage ../tools/networking/htpdate { };
 
   http-prompt = callPackage ../tools/networking/http-prompt { };
