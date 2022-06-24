From: "ash" <ash@sorrel.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kestrel: init at 0.9.0
Date: Fri, 24 Jun 2022 14:14:39 +0000
Message-ID: <178872.patch.00af42ce23c2@nixpkgs.nixlore.dev>
In-Reply-To: <178872@nixpkgs.nixlore.dev>
References: <178872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178872/commits/00af42ce23c2a14b5a04e26f3aff9f7289b9421f
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/kestrel/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/security/kestrel/default.nix

diff --git a/pkgs/tools/security/kestrel/default.nix b/pkgs/tools/security/kestrel/default.nix
new file mode 100644
index 000000000000..0bd39f209ada
--- /dev/null
+++ b/pkgs/tools/security/kestrel/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "kestrel";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "finfet";
+    repo = "kestrel";
+    rev = "v${version}";
+    sha256 = "MZ/FmRi8Dairmr+TdrfjbGAKMQuQJYtKfb8UIAtNRos=";
+  };
+
+  cargoSha256 = "sha256-Hda7deOubywQuxz7kGtK0fDEN60UhYI/pFLqU/l2VPs=";
+
+  meta = with lib; {
+    description = "A data-at-rest file encryption program that lets you encrypt files to anyone with a public key";
+    homepage = "https://getkestrel.com";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.sersorrel ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2d5472383b0..fac78a3929cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2502,6 +2502,8 @@ with pkgs;
 
   itch = callPackage ../games/itch {};
 
+  kestrel = callPackage ../tools/security/kestrel { };
+
   lastpass-cli = callPackage ../tools/security/lastpass-cli { };
 
   leetcode-cli = callPackage ../applications/misc/leetcode-cli { };
