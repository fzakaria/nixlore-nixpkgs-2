From: "Raymen Scholten" <raymenscholten@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stellar-horizon: init at 2.16.0
Date: Sat, 09 Apr 2022 12:35:17 +0000
Message-ID: <167989.patch.42953213e7c4@nixpkgs.nixlore.dev>
In-Reply-To: <167989@nixpkgs.nixlore.dev>
References: <167989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167989/commits/42953213e7c4e269d0b7deaa84fdc50889d410b9
X-GitHub-Login: raymens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/stellar-horizon/default.nix   | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/applications/blockchains/stellar-horizon/default.nix

diff --git a/pkgs/applications/blockchains/stellar-horizon/default.nix b/pkgs/applications/blockchains/stellar-horizon/default.nix
new file mode 100644
index 000000000000..4e0810a9c2cc
--- /dev/null
+++ b/pkgs/applications/blockchains/stellar-horizon/default.nix
@@ -0,0 +1,44 @@
+#with import <nixpkgs> {};
+
+{ lib, stdenv, buildGoModule, fetchFromGitHub }:
+
+let
+  # A list of binaries to put into separate outputs
+  bins = [
+    "horizon"
+  ];
+
+in buildGoModule rec {
+  pname = "stellar-horizon";
+  version = "2.16.0";
+
+  src = fetchFromGitHub {
+    owner = "stellar";
+    repo = "go";
+    rev = "horizon-v${version}";
+    sha256 = "sha256-5Q2H+z+1JoDeoMTyczJfLul4k/wyB1mv/Q3tICdMaE8=";
+  };
+
+  vendorSha256 = "sha256-Vrfc4nrUjoP2xOXZW1QBBktAQdD1ksCN6Ye86l+Y9Uo=";
+  proxyVendor = true;
+
+  outputs = [ "out" ] ++ bins;
+
+  # Move binaries to separate outputs and symlink them back to $out
+  postInstall = lib.concatStringsSep "\n" (
+    builtins.map (bin: "mkdir -p \$${bin}/bin && mv $out/bin/${bin} \$${bin}/bin/ && ln -s \$${bin}/bin/${bin} $out/bin/") bins
+  );
+
+  ldflags = [ "-X github.com/stellar/go/support/app.version=${version}" ];
+
+  subPackages = [
+    "services/horizon"
+  ];
+
+  meta = with lib; {
+    homepage = "https://stellar.org/";
+    description = "Client facing API server for the Stellar ecosystem.";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+  };
+}
