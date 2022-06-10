From: "Bruno Paulin" <brunopaulin@bpaulin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault-medusa: init at 0.3.5
Date: Fri, 10 Jun 2022 17:46:57 +0000
Message-ID: <177196.patch.390fc0a8f3e5@nixpkgs.nixlore.dev>
In-Reply-To: <177196@nixpkgs.nixlore.dev>
References: <177196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177196/commits/390fc0a8f3e5e1dd3fb83604cbaee24b3e274d6a
X-GitHub-Login: bpaulin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/vault-medusa/default.nix | 22 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/security/vault-medusa/default.nix

diff --git a/pkgs/tools/security/vault-medusa/default.nix b/pkgs/tools/security/vault-medusa/default.nix
new file mode 100644
index 000000000000..552fa90a4c14
--- /dev/null
+++ b/pkgs/tools/security/vault-medusa/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  pname = "vault-medusa";
+  version = "0.3.5";
+
+  src = fetchFromGitHub {
+    owner = "jonasvinther";
+    repo = "medusa";
+    rev = "v${version}";
+    sha256 = "sha256-W5OkLOtRH1l/h3liV7ANyS3jqu0IGM5ZnZGAk/Yaz6I=";
+  };
+
+  vendorSha256 = "sha256-mlZHA5XGtOg4yd1iepWvxPWx0VaIY3XotlW6CEm7i1k=";
+
+  meta = with lib; {
+    description = "A cli tool for importing and exporting Hashicorp Vault secrets";
+    homepage = "https://github.com/jonasvinther/medusa";
+    license = licenses.mit;
+    maintainers = with maintainers; [ "bpaulin" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 899a1823ed86..795bbf09dc47 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34815,6 +34815,8 @@ with pkgs;
 
   vault = callPackage ../tools/security/vault { };
 
+  vault-medusa = callPackage ../tools/security/vault-medusa { };
+
   vault-bin = callPackage ../tools/security/vault/vault-bin.nix { };
 
   vaultenv = haskell.lib.justStaticExecutables haskellPackages.vaultenv;
