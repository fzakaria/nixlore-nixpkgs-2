From: "Rob Blanckaert" <rob@basicer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luau: init at 0.525
Date: Thu, 05 May 2022 07:17:17 +0000
Message-ID: <171631.patch.eafa7ee9b400@nixpkgs.nixlore.dev>
In-Reply-To: <171631@nixpkgs.nixlore.dev>
References: <171631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171631/commits/eafa7ee9b400fa57af9ee550abacf450afc9f869
X-GitHub-Login: basicer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../development/interpreters/luau/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/interpreters/luau/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 81631a4293f6..e3acf924d1ef 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1360,6 +1360,12 @@
       fingerprint = "A3E1 C409 B705 50B3 BF41  492B 5684 0A61 4DBE 37AE";
     }];
   };
+  basicer = {
+    email = "basicer@gmail.com";
+    github = "basicer";
+    githubId = 671513;
+    name = "Rob Blanckaert";
+  };
   basvandijk = {
     email = "v.dijk.bas@gmail.com";
     github = "basvandijk";
diff --git a/pkgs/development/interpreters/luau/default.nix b/pkgs/development/interpreters/luau/default.nix
new file mode 100644
index 000000000000..193a67a65733
--- /dev/null
+++ b/pkgs/development/interpreters/luau/default.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, fetchFromGitHub, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "luau";
+  version = "0.525";
+
+  src = fetchFromGitHub {
+    owner = "roblox";
+    repo = "luau";
+    rev = version;
+    sha256 = "sha256-6317vVWfih3YRj/dINhA74F5Fiu/p06an46yGFYZ7Qg=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  installPhase = ''
+    install -Dm755 luau $out/bin/luau
+    install -Dm755 luau-analyze $out/bin/luau-analyze
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    ./Luau.UnitTest && ./Luau.Conformance
+  '';
+
+  meta = {
+    homepage = "https://luau-lang.org";
+    description = "A fast, small, safe, gradually typed embeddable scripting language derived from Lua";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.basicer ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ef3edd9130b..8daab9871ad5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14252,6 +14252,8 @@ with pkgs;
     lua = lua5_1; # doesn't work with any other :(
   };
 
+  luau = callPackage ../development/interpreters/luau { };
+
   ### END OF LUA
 
   ### CuboCore
