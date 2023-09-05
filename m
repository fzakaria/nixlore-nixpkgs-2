From: "Quantenzitrone" <quantenzitrone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sssnake: init at 0.3.2
Date: Tue, 05 Sep 2023 15:01:17 +0000
Message-ID: <253441.patch.ba35ce0329da@nixpkgs.nixlore.dev>
In-Reply-To: <253441@nixpkgs.nixlore.dev>
References: <253441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253441/commits/ba35ce0329da54f811f6943e38eb4c90a33b1ec2
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sssnake/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ss/sssnake/package.nix

diff --git a/pkgs/by-name/ss/sssnake/package.nix b/pkgs/by-name/ss/sssnake/package.nix
new file mode 100644
index 0000000000000..cf996d01ac620
--- /dev/null
+++ b/pkgs/by-name/ss/sssnake/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+  ...
+}:
+stdenv.mkDerivation rec {
+  pname = "sssnake";
+  version = "0.3.2";
+  src = fetchFromGitHub {
+    owner = "angeljumbo";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-zkErOV6Az0kJdwyXzMCnVW1997zpAB79TBvf/41Igic=";
+  };
+  nativeBuildInputs = [ncurses];
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+  meta = with lib; {
+    description = mdDoc ''
+      Cli snake game that plays itself
+    '';
+    homepage = "https://github.com/angeljumbo/sssnake";
+    license = with licenses; [mit];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [quantenzitrone];
+  };
+}
