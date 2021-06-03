From: "Roger Qiu" <roger@formbay.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra: init at v1.10.2
Date: Thu, 03 Jun 2021 06:08:01 +0000
Message-ID: <125466.patch.f8a18f13af1e@nixpkgs.nixlore.dev>
In-Reply-To: <125466@nixpkgs.nixlore.dev>
References: <125466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125466/commits/f8a18f13af1eba474c3b61cb7aee0d239e36d8e1
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hydra/default.nix | 33 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/misc/hydra/default.nix

diff --git a/pkgs/applications/misc/hydra/default.nix b/pkgs/applications/misc/hydra/default.nix
new file mode 100644
index 000000000000..56a5472c3ce5
--- /dev/null
+++ b/pkgs/applications/misc/hydra/default.nix
@@ -0,0 +1,33 @@
+{ fetchFromGitHub, buildGoModule, lib, stdenv }:
+
+buildGoModule rec {
+  pname = "hydra";
+  version = "1.10.2";
+
+  src = fetchFromGitHub {
+    owner = "ory";
+    repo = "hydra";
+    rev = "v${version}";
+    sha256 = "01q4ihhf06iyk84ssnz9r479zg5n9bnj58pv8fcfjm9ai1mvb1il";
+  };
+
+  vendorSha256 = "1ba2g2fzhpml5b8kz2y15ng83l7884mzn6rl1qj4dlwz6vhhx6qq";
+
+  subPackages = [ "." ];
+
+  buildFlags = [ "-tags sqlite" ];
+
+  doCheck = false;
+
+  preBuild = ''
+    # patchShebangs doesn't work for this Makefile, do it manually
+    substituteInPlace Makefile --replace '/bin/bash' '${stdenv.shell}'
+  '';
+
+  meta = with lib; {
+    maintainers = with maintainers; [ cmcdragonkai ];
+    homepage = "https://www.ory.sh/hydra/";
+    license = licenses.asl20;
+    description = "OpenID Certified OAuth 2.0 Server and OpenID Connect Provider optimized for low-latency, high throughput, and low resource consumption";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b39120e921d8..551689ab93d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15477,6 +15477,8 @@ in
 
   hydra-check = with python3.pkgs; toPythonApplication hydra-check;
 
+  hydra = callPackage ../applications/misc/hydra { };
+
   hyena = callPackage ../development/libraries/hyena { };
 
   hyperscan = callPackage ../development/libraries/hyperscan { };
