From: "Vladimir Pouzanov" <farcaller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resgate: init at 1.7.5
Date: Mon, 16 Jan 2023 09:53:03 +0000
Message-ID: <211061.patch.496db77f2be6@nixpkgs.nixlore.dev>
In-Reply-To: <211061@nixpkgs.nixlore.dev>
References: <211061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211061/commits/496db77f2be6f89036fb07652ce0fa52add8bd04
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/resgate/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/servers/resgate/default.nix

diff --git a/pkgs/servers/resgate/default.nix b/pkgs/servers/resgate/default.nix
new file mode 100644
index 000000000000..1650dcd81955
--- /dev/null
+++ b/pkgs/servers/resgate/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "resgate";
+  version = "1.7.5";
+
+  src = fetchFromGitHub {
+    owner = "resgateio";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-CAK2BjHa/l4cAWUKL0hGjqKi/Cdg+/K/MlnDreB69YE=";
+  };
+
+  vendorHash = "sha256-6uLCZvvQ8lRug6TlavQ1t73RqJlLCRxTwUhMp3OMMB0=";
+
+  meta = with lib; {
+    description = "A Realtime API Gateway used with NATS to build REST, real time, and RPC APIs";
+    homepage = "https://resgate.io";
+    license = licenses.mit;
+    maintainers = with maintainers; [ farcaller ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98a181e7d1e0..8242236c06a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38597,4 +38597,6 @@ with pkgs;
   tubekit = callPackage ../applications/networking/cluster/tubekit/wrapper.nix { };
 
   tubekit-unwrapped = callPackage ../applications/networking/cluster/tubekit { };
+
+  resgate = callPackage ../servers/resgate { };
 }
