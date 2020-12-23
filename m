From: "Le Anh Duc" <anhdle14@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wtfutil: init at 0.34.0
Date: Wed, 23 Dec 2020 08:36:53 +0000
Message-ID: <107449.patch.953eed6cd3f7@nixpkgs.nixlore.dev>
In-Reply-To: <107449@nixpkgs.nixlore.dev>
References: <107449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107449/commits/953eed6cd3f7fc852565f8f6dc3a301fee0a9148
X-GitHub-Login: anhdle14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wtfutil/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/misc/wtfutil/default.nix

diff --git a/pkgs/tools/misc/wtfutil/default.nix b/pkgs/tools/misc/wtfutil/default.nix
new file mode 100644
index 000000000000..58929b7c4b1b
--- /dev/null
+++ b/pkgs/tools/misc/wtfutil/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "wtfutil";
+  version = "0.34.0";
+
+  src = fetchFromGitHub {
+    owner = "wtfutil";
+    repo = "wtf";
+    rev = "v${version}";
+    sha256 = "2feaem2ABxquEmNYJgoB2HqCAwDfyE5ch9IvxENu/gc=";
+  };
+
+  vendorSha256 = "NO2pzKM5vX+u3SsQduDr4P2qxmaVZnqFNiCoqf3Glso=";
+
+  meta = with stdenv.lib; {
+    description = "WTF is the personal information dashboard for your terminal.";
+    homepage = "https://github.com/wtfutil/wtf";
+    license = licenses.mit;
+    maintainers = with maintainers; [ anhdle14 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36dafc455852..3bae9b988921 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28976,4 +28976,6 @@ in
   lc3tools = callPackage ../development/tools/lc3tools {};
 
   zktree = callPackage ../applications/misc/zktree {};
+
+  wtfutil = callPackage ../tools/misc/wtfutil {};
 }
