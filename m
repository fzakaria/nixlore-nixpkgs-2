From: "Tristan Pinaudeau" <tristan@tic.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] mdfmt: init at 29e3d55
Date: Tue, 23 Aug 2022 15:35:31 +0000
Message-ID: <188040.patch.35c7dc55196c@nixpkgs.nixlore.dev>
In-Reply-To: <188040@nixpkgs.nixlore.dev>
References: <188040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188040/commits/35c7dc55196c4dfb0943b2b4a215d6898ef889c5
X-GitHub-Login: 0b11stan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mdfmt/default.nix | 25 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/tools/mdfmt/default.nix

diff --git a/pkgs/development/tools/mdfmt/default.nix b/pkgs/development/tools/mdfmt/default.nix
new file mode 100644
index 000000000000..2a7fbb9b931f
--- /dev/null
+++ b/pkgs/development/tools/mdfmt/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "mdfmt";
+  version = "29e3d55";
+
+  src = fetchFromGitHub {
+    owner = "moorereason";
+    repo = "mdfmt";
+    rev = "v${version}";
+    sha256 = "122k9rjm4g0cksgg1pywm3q64qhgvyq2275mrszjcp4ry15kpd74";
+  };
+
+  vendorSha256 = "sha256-hNlVSelaU0DAfeRfz4qfXfmXeBIoWlf57S58jwE6/Zk=";
+
+  meta = with lib; {
+    description = "Like gofmt, but for Markdown with front matter";
+    homepage = "https://github.com/moorereason/mdfmt";
+    license = licenses.mit;
+    maintainers = with maintainers; [Ob11stan];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d7e51dae0ca1..41d0eaa05dfc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36635,4 +36635,6 @@ with pkgs;
   swift-corelibs-libdispatch = callPackage ../development/libraries/swift-corelibs-libdispatch { };
 
   swaysettings = callPackage ../applications/misc/swaysettings { };
+
+  mdfmt = callPackage ../development/tools/mdfmt { };
 }
