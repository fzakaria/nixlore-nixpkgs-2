From: "Arian van Putten" <arian@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ory-hydra: init at 2.0.3
Date: Mon, 20 Mar 2023 09:51:32 +0000
Message-ID: <222162.patch.8db2d7a1ff00@nixpkgs.nixlore.dev>
In-Reply-To: <222162@nixpkgs.nixlore.dev>
References: <222162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222162/commits/8db2d7a1ff00476817375d85b4620eb5b2eb262a
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ory-hydra/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/servers/ory-hydra/default.nix

diff --git a/pkgs/servers/ory-hydra/default.nix b/pkgs/servers/ory-hydra/default.nix
new file mode 100644
index 000000000000..28167ba2edc0
--- /dev/null
+++ b/pkgs/servers/ory-hydra/default.nix
@@ -0,0 +1,19 @@
+{ fetchFromGitHub, buildGoModule, lib, stdenv }:
+buildGoModule rec {
+  pname = "ory-hydra";
+  version = "2.0.3";
+  src = fetchFromGitHub {
+    owner = "ory";
+    repo = "hydra";
+    rev = "v${version}";
+    sha256 = "sha256-TFJZGLqzJHFqabZaVh1219xGzNuJ1CRiZADtvWo8964=";
+  };
+  vendorSha256 = "sha256-xGe50VHnjyCJ3XGJ95S+Axngcp/Jmkn/V65iDYVmE+c=";
+  subPackages = [ "." ];
+  meta = with lib; {
+    maintainers = with maintainers; [ arianvp ];
+    homepage = "https://www.ory.sh/hydra/";
+    license = licenses.asl20;
+    description = "OpenID Certified™ OpenID Connect and OAuth Provider written in Go - cloud native, security-first, open source API security for your infrastructure. SDKs for any language. Works with Hardware Security Modules. Compatible with MITREid.";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 298703f74cd2..56a85e70421b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39645,4 +39645,6 @@ with pkgs;
   udict = callPackage ../applications/misc/udict { };
 
   duden = callPackage ../applications/misc/duden { };
+
+  ory-hydra = callPackage ../servers/ory-hydra { };
 }
