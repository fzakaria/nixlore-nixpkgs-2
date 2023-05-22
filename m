From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shell-mommy: init at unstable-2023-03-08
Date: Mon, 22 May 2023 13:22:15 +0000
Message-ID: <233415.patch.2ee92136dde9@nixpkgs.nixlore.dev>
In-Reply-To: <233415@nixpkgs.nixlore.dev>
References: <233415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233415/commits/2ee92136dde9a5e46e6d9d15a6f574452088c4c2
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/shell-mommy/default.nix | 27 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/misc/shell-mommy/default.nix

diff --git a/pkgs/tools/misc/shell-mommy/default.nix b/pkgs/tools/misc/shell-mommy/default.nix
new file mode 100644
index 000000000000..b5b41b9ec0f9
--- /dev/null
+++ b/pkgs/tools/misc/shell-mommy/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "shell-mommy";
+  version = "unstable-2023-03-08";
+
+  src = fetchFromGitHub {
+    owner = "sudofox";
+    repo = pname;
+    rev = "0c4d87ede2da93b65c990c18b9ab2d0b357f15f0";
+    hash = "sha256-9bW0n7qOETMY8GrOdaCgpZtPWaE6O040U91Ts42cut4=";
+  };
+
+  installPhase = ''
+    install -Dt $out/bin shell-mommy.sh
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/sudofox/shell-mommy";
+    description = "Mommy is here for you on the command line ~ heart";
+    license = "";
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 286c1b225790..0fe25dac4057 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5801,6 +5801,8 @@ with pkgs;
 
   shell-hist = callPackage ../tools/misc/shell-hist { };
 
+  shell-mommy = callPackage ../tools/misc/shell-mommy { };
+
   shellhub-agent = callPackage ../applications/networking/shellhub-agent { };
 
   shellclear = callPackage ../tools/security/shellclear { };
