From: "Scott Little" <jupiter@m.rdis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hut: init at 0bcc6681
Date: Thu, 17 Feb 2022 20:55:51 +0000
Message-ID: <160504.patch.da6566289ee5@nixpkgs.nixlore.dev>
In-Reply-To: <160504@nixpkgs.nixlore.dev>
References: <160504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160504/commits/da6566289ee5fe117a3e63354e0f070447a65dfa
X-GitHub-Login: CodeLongAndProsper90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/hut/default.nix             | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/version-management/git-and-tools/hut/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/hut/default.nix b/pkgs/applications/version-management/git-and-tools/hut/default.nix
new file mode 100644
index 000000000000..a1b2339eabfe
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/hut/default.nix
@@ -0,0 +1,32 @@
+{ buildGoModule, fetchFromSourcehut, lib, scdoc }:
+buildGoModule rec {
+  pname = "hut";
+  # No versions are listed upstream
+  version = "0bcc6681";
+
+  src = fetchFromSourcehut {
+    owner = "~emersion";
+    repo = "hut";
+    # There are no tagged releases
+    rev = "0bcc6681048938e5bb4f5fc836523e9b9ef5d993";
+    sha256 = "sha256-hzXtFfrcgc0uKtSSHbE0cgFtpVtS/MjtGvAEdveIXZQ="; 
+  };
+
+  vendorSha256 = "sha256-zdQvk0M1a+Y90pnhqIpKxLJnlVJqMoSycewTep2Oux4=";
+
+  nativeBuildInputs = [ scdoc ];
+  
+  postBuild = ''
+    make doc/hut.1
+  '';
+
+  postInstall = ''
+    install -Dpm 0644 doc/hut.1 -t $out/share/man1/
+  '';
+  meta = with lib; {
+    description = "A CLI tool for sr.ht.";
+    homepage = "https://git.sr.ht/~emersion/hut";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ CodeLongAndProsper90 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f04221ee894..a3f2570cfb74 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6525,6 +6525,8 @@ with pkgs;
 
   humanfriendly = with python3Packages; toPythonApplication humanfriendly;
 
+  hut = callPackage ../applications/version-management/git-and-tools/hut { };
+
   hwinfo = callPackage ../tools/system/hwinfo { };
 
   hybridreverb2 = callPackage ../applications/audio/hybridreverb2 {
