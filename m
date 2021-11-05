From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] leqm-nrt: init at 0.20-cth
Date: Fri, 05 Nov 2021 00:58:14 +0000
Message-ID: <144680.patch.dabc7da226af@nixpkgs.nixlore.dev>
In-Reply-To: <144680@nixpkgs.nixlore.dev>
References: <144680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144680/commits/dabc7da226afbf9690da298cdba729d91a8f946d
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/leqm-nrt/default.nix            | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/libraries/leqm-nrt/default.nix

diff --git a/pkgs/development/libraries/leqm-nrt/default.nix b/pkgs/development/libraries/leqm-nrt/default.nix
new file mode 100644
index 000000000000..a5b2dad22f2b
--- /dev/null
+++ b/pkgs/development/libraries/leqm-nrt/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, wafHook
+, python3
+, pkg-config
+, ffmpeg
+, libsndfile
+}:
+
+stdenv.mkDerivation rec {
+  pname = "leqm-nrt";
+  version = "0.20-cth";
+
+  src = fetchFromGitHub {
+    owner = "cth103";
+    repo = "leqm-nrt";
+    rev = "93ae9e6e4319a792cbfe5302dddc1b7781c55c76";
+    sha256 = "08bsj2fp9waa3j11dqmn50w9lvhx960fmd5xcpjnxv3v0mkr7jsg";
+  };
+
+  postPatch = ''
+    substituteInPlace wscript \
+      --replace "this_version = " "this_version = 'v${version}' #" \
+      --replace "last_version = " "last_version = 'v${version}' #"
+  '';
+
+  buildInputs = [
+    ffmpeg
+    libsndfile
+  ];
+
+  nativeBuildInputs = [
+    wafHook
+    python3
+    pkg-config
+  ];
+
+  meta = with lib; {
+    description = "Implementation of Leq(M) measurement";
+    homepage = "https://github.com/lucat/leqm-nrt";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ lukegb ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e838fad5b17b..9143eb35e880 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17372,6 +17372,8 @@ with pkgs;
 
   lensfun = callPackage ../development/libraries/lensfun {};
 
+  leqm-nrt = callPackage ../development/libraries/leqm-nrt { };
+
   lesstif = callPackage ../development/libraries/lesstif { };
 
   leveldb = callPackage ../development/libraries/leveldb { };
