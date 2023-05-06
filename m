From: =?utf-8?q?Sebastian_Reu=C3=9Fe?= <seb@schattenkopie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rabtap: init at 1.38.2
Date: Sat, 06 May 2023 19:33:09 +0000
Message-ID: <230385.patch.ce3f0d4e037d@nixpkgs.nixlore.dev>
In-Reply-To: <230385@nixpkgs.nixlore.dev>
References: <230385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230385/commits/ce3f0d4e037de8153f35d9d452e3a80baecb18a6
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/rabtap/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/tools/networking/rabtap/default.nix

diff --git a/pkgs/tools/networking/rabtap/default.nix b/pkgs/tools/networking/rabtap/default.nix
new file mode 100644
index 000000000000..9407fb3c24f2
--- /dev/null
+++ b/pkgs/tools/networking/rabtap/default.nix
@@ -0,0 +1,20 @@
+{ buildGoModule, fetchFromGitHub, lib }: buildGoModule rec {
+  pname = "rabtap";
+  version = "1.38.2";
+
+  src = fetchFromGitHub {
+    owner = "jandelgado";
+    repo = "rabtap";
+    rev = "v${version}";
+    sha256 = "sha256-l35MHr7NWBlzKcGSDGjHTwGfnDrOpjeJp9/YAp1Areo=";
+  };
+
+  vendorSha256 = "sha256-sJFMef9VnU6iKGf9UwEK60axLUBkubFWgI+pWKjaWNU=";
+
+  meta = with lib; {
+    description = "RabbitMQ wire tap and swiss army knife";
+    license = licenses.gpl3Only;
+    homepage = "https://github.com/jandelgado/rabtap";
+    maintainers = with maintainers; [ eigengrau ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 679e3b4beb42..83c430c84e32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1637,6 +1637,8 @@ with pkgs;
 
   quich = callPackage ../tools/misc/quich { } ;
 
+  rabtap = callPackage ../tools/networking/rabtap { } ;
+
   redfang = callPackage ../tools/networking/redfang { };
 
   s0ix-selftest-tool = callPackage ../tools/system/s0ix-selftest-tool { };
