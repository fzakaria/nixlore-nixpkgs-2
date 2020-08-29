From: "Dustin Frisch" <fooker@lab.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] concourse-bin: init at 6.5.1
Date: Sat, 29 Aug 2020 20:06:39 +0000
Message-ID: <96637.patch.fdd13b18bfc2@nixpkgs.nixlore.dev>
In-Reply-To: <96637@nixpkgs.nixlore.dev>
References: <96637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96637/commits/fdd13b18bfc2fa78d3ffb5e8a155e2938ba5e4b7
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../concourse-bin/default.nix                 | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/continuous-integration/concourse-bin/default.nix

diff --git a/pkgs/development/tools/continuous-integration/concourse-bin/default.nix b/pkgs/development/tools/continuous-integration/concourse-bin/default.nix
new file mode 100644
index 000000000000..f2bc418e6596
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse-bin/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, lib
+, fetchurl, autoPatchelfHook }:
+
+stdenv.mkDerivation rec {
+  pname = "concourse-bin";
+  version = "6.5.1";
+
+  src = fetchurl {
+    url = "https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-linux-amd64.tgz";
+    sha256 = "ec0ed4a68a7221edea8ded0f569655298419ef4de8f9193b59dcd5098a4a360c";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  installPhase = ''
+    install -m755 -D bin/concourse $out/bin/concourse
+  '';
+
+  meta = with lib; {
+    description = "Concourse is a pipeline-based continuous thing-doer.";
+    homepage = "https://concourse-ci.org/docs.html";
+    license = licenses.asl20;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ fooker ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a8d0d94a105..07645732295a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10725,6 +10725,8 @@ in
 
   cli11 = callPackage ../development/tools/misc/cli11 { };
 
+  concourse-bin = callPackage ../development/tools/continuous-integration/concourse-bin { };
+
   dcadec = callPackage ../development/tools/dcadec { };
 
   dejagnu = callPackage ../development/tools/misc/dejagnu { };
