From: "Roger Qiu" <roger@formbay.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ory-hydra: init at 1.10.2
Date: Sat, 13 Nov 2021 13:01:20 +0000
Message-ID: <145747.patch.7d39fb09b08e@nixpkgs.nixlore.dev>
In-Reply-To: <145747@nixpkgs.nixlore.dev>
References: <145747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145747/commits/7d39fb09b08ef03db041e9745933fe936cefdc3e
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ory-hydra/default.nix | 29 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/misc/ory-hydra/default.nix

diff --git a/pkgs/applications/misc/ory-hydra/default.nix b/pkgs/applications/misc/ory-hydra/default.nix
new file mode 100644
index 000000000000..bd74d4283e6a
--- /dev/null
+++ b/pkgs/applications/misc/ory-hydra/default.nix
@@ -0,0 +1,29 @@
+{ fetchFromGitHub, buildGoModule, lib, stdenv }:
+
+buildGoModule rec {
+  pname = "ory-hydra";
+  version = "1.10.7";
+
+  src = fetchFromGitHub {
+    owner = "ory";
+    repo = "hydra";
+    rev = "v${version}";
+    sha256 = "sha256-/cuzMTOMtju24tRO8KtW8yzztYFj9dSZRnYOMyAVMsk=";
+  };
+
+  vendorSha256 = "sha256-H3lAjlDpEcdQlFc5mwHOHhPjTSltUEleKIyZwUcXmtI=";
+
+  subPackages = [ "." ];
+
+  preBuild = ''
+    # patchShebangs doesn't work for this Makefile, do it manually
+    substituteInPlace Makefile --replace '/bin/bash' '${stdenv.shell}'
+  '';
+
+  meta = with lib; {
+    maintainers = with maintainers; [ cmcdragonkai StillerHarpo ];
+    homepage = "https://www.ory.sh/hydra/";
+    license = licenses.asl20;
+    description = "OpenID Certified OAuth 2.0 Server and OpenID Connect Provider optimized for low-latency, high throughput, and low resource consumption";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25f28f2cece7..fdb775185723 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18918,6 +18918,8 @@ with pkgs;
 
   ortp = callPackage ../development/libraries/ortp { };
 
+  ory-hydra = callPackage ../applications/misc/ory-hydra { };
+
   openhmd = callPackage ../development/libraries/openhmd { };
 
   openrct2 = callPackage ../games/openrct2 { };
