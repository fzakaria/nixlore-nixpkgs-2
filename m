From: "Taha Gharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: calcure: init at 1.7
Date: Fri, 21 Jan 2022 03:19:41 +0000
Message-ID: <156003.patch.382fa6037a48@nixpkgs.nixlore.dev>
In-Reply-To: <156003@nixpkgs.nixlore.dev>
References: <156003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156003/commits/382fa6037a480aee6ec3ad2f2ea118f688c5a50a
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calcure/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/misc/calcure/default.nix

diff --git a/pkgs/applications/misc/calcure/default.nix b/pkgs/applications/misc/calcure/default.nix
new file mode 100644
index 000000000000..6ed2cb8e84d7
--- /dev/null
+++ b/pkgs/applications/misc/calcure/default.nix
@@ -0,0 +1,22 @@
+{ lib, python3, fetchFromGitHub }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "calcure";
+  version = "1.7";
+
+  src = fetchFromGitHub {
+    owner = "anufrievroman";
+    repo = "calcure";
+    rev = "${version}";
+    sha256 = "sha256-ciuk41DFQJfg9S/Lwf8qIANDd6DfxW8nchxYXpkQCOE=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [ holidays ];
+
+  meta = with lib; {
+    description = "Calendar and task manager for Linux terminal with minimal and customizable UI";
+    homepage = "https://github.com/anufrievroman/calcure";
+    license = licenses.mit;
+    maintainers = with maintainers; [ taha ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8acac45bc2ec..9d0d7cb7195f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24580,6 +24580,8 @@ with pkgs;
       inherit (gnome2) libglade;
   };
 
+  calcure = callPackage ../applications/misc/calcure { };
+
   calcurse = callPackage ../applications/misc/calcurse { };
 
   calculix = callPackage ../applications/science/math/calculix {};
