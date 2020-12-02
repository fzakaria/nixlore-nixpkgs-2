From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mmtc: init at 0.2.6
Date: Wed, 02 Dec 2020 15:15:06 +0000
Message-ID: <105702.patch.63a202a4d57e@nixpkgs.nixlore.dev>
In-Reply-To: <105702@nixpkgs.nixlore.dev>
References: <105702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105702/commits/63a202a4d57e13c76c32260690776b667624cd72
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mmtc/default.nix | 38 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/audio/mmtc/default.nix

diff --git a/pkgs/applications/audio/mmtc/default.nix b/pkgs/applications/audio/mmtc/default.nix
new file mode 100644
index 000000000000..e441274e0e7b
--- /dev/null
+++ b/pkgs/applications/audio/mmtc/default.nix
@@ -0,0 +1,38 @@
+{ callPackage, fetchFromGitHub, rustPlatform, stdenv }:
+
+let
+  rust = (let
+    mozilla = fetchFromGitHub {
+      owner = "mozilla";
+      repo = "nixpkgs-mozilla";
+      rev = "8c007b60731c07dd7a052cce508de3bb1ae849b4";
+      sha256 = "1zybp62zz0h077zm2zmqs2wcg3whg6jqaah9hcl1gv4x8af4zhs6";
+    };
+  in callPackage "${mozilla.out}/package-set.nix"
+  { }).latest.rustChannels.nightly.rust;
+in rustPlatform.buildRustPackage.override {
+  cargo = rust;
+  rustc = rust;
+} rec {
+  pname = "mmtc";
+  version = "0.2.6";
+
+  src = fetchFromGitHub {
+    owner = "figsoda";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "136ixb6d2dnz5rl9grxb49nq1qkilczbfyfbgi0xzkkzz2119dlm";
+  };
+
+  RUSTFLAGS = "";
+
+  cargoSha256 = "1g3512gi4z3hykr9f04rslm6aymk8lph6g851qwq0aip8jjqgz5h";
+
+  meta = with stdenv.lib; {
+    description =
+      "Minimal mpd terminal client that aims to be simple yet highly configurable";
+    homepage = "https://github.com/figsoda/mmtc";
+    license = licenses.mpl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8666e20deafb..4710e576d2ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22539,6 +22539,8 @@ in
 
   MMA = callPackage ../applications/audio/MMA { };
 
+  mmtc = callPackage ../applications/audio/mmtc { };
+
   mmex = callPackage ../applications/office/mmex {
     wxGTK30 = wxGTK30.override {
       withWebKit = true;
