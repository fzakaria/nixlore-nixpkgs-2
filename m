From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sipexer: init at 1.0.3
Date: Fri, 05 Aug 2022 17:00:06 +0000
Message-ID: <185278.patch.b04f55add6ca@nixpkgs.nixlore.dev>
In-Reply-To: <185278@nixpkgs.nixlore.dev>
References: <185278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185278/commits/b04f55add6ca72dae779fb2652b4bfff15537050
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sipexer/default.nix | 26 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/networking/sipexer/default.nix

diff --git a/pkgs/tools/networking/sipexer/default.nix b/pkgs/tools/networking/sipexer/default.nix
new file mode 100644
index 000000000000..64ad25ea7dfe
--- /dev/null
+++ b/pkgs/tools/networking/sipexer/default.nix
@@ -0,0 +1,26 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+}:
+
+buildGoModule rec {
+  pname = "sipexer";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "miconda";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-cM40hxHMBH0wT1prSRipAZscSBxkZX7riwCrnLQUT0k=";
+  };
+
+  vendorSha256 = "sha256-q2uNqKZc6Zye7YimPDrg40o68Fo4ux4fygjVjJdhqQU=";
+
+  meta = with lib; {
+    description = "Modern and flexible SIP CLI tool";
+    homepage = "https://github.com/miconda/sipexer";
+    changelog = "https://github.com/miconda/sipexer/releases/tag/v${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ astro ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 50140c0553a9..43e66c20395e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10667,6 +10667,8 @@ with pkgs;
 
   simplescreenrecorder = libsForQt5.callPackage ../applications/video/simplescreenrecorder { };
 
+  sipexer = callPackage ../tools/networking/sipexer { };
+
   sipsak = callPackage ../tools/networking/sipsak { };
 
   sipvicious = python3Packages.callPackage ../tools/security/sipvicious { };
