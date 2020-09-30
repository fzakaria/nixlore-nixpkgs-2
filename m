From: "Jared Tobin" <jared@jtobin.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vul: init at unstable-2020-02-25
Date: Wed, 30 Sep 2020 23:38:47 +0000
Message-ID: <99207.patch.5da02c9559e5@nixpkgs.nixlore.dev>
In-Reply-To: <99207@nixpkgs.nixlore.dev>
References: <99207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99207/commits/5da02c9559e5639d530ef593688d3de3f7d80b67
X-GitHub-Login: jtobin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/vul/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/misc/vul/default.nix

diff --git a/pkgs/applications/misc/vul/default.nix b/pkgs/applications/misc/vul/default.nix
new file mode 100644
index 000000000000..88d8cac42c42
--- /dev/null
+++ b/pkgs/applications/misc/vul/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, fetchpatch }:
+
+stdenv.mkDerivation rec {
+  pname = "vul";
+  version = "unstable-2020-02-15";
+
+  src = fetchFromGitHub {
+    owner = "LukeSmithxyz";
+    repo = pname;
+    rev = "f6ebd8f6b6fb8a111e7b59470d6748fcbe71c559";
+    sha256 = "09rq51g1cbss3llzcij37f3zjf5kqf139hzl2ajfa65crmzphjb9";
+  };
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Latin Vulgate Bible on the Command Line";
+    homepage = "https://github.com/LukeSmithxyz/vul";
+    license = licenses.publicDomain;
+    maintainers = [ maintainers.jtobin ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95d9f125e473..cab9af8ee64f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11739,6 +11739,8 @@ in
 
   visualvm = callPackage ../development/tools/java/visualvm { };
 
+  vul = callPackage ../applications/misc/vul { };
+
   vultr = callPackage ../development/tools/vultr { };
 
   vultr-cli = callPackage ../development/tools/vultr-cli { };
