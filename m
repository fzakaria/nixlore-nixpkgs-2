From: "lois.postula" <lois.postula@foresightmining.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vault-ssh-helper: init at 0.2.1
Date: Sat, 02 Sep 2023 16:46:43 +0000
Message-ID: <252973.patch.9d6b538bfd37@nixpkgs.nixlore.dev>
In-Reply-To: <252973@nixpkgs.nixlore.dev>
References: <252973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252973/commits/9d6b538bfd37898bcb64be3abfe3bb02781f4868
X-GitHub-Login: loispostula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/vault-ssh-helper/default.nix     | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/tools/security/vault-ssh-helper/default.nix

diff --git a/pkgs/tools/security/vault-ssh-helper/default.nix b/pkgs/tools/security/vault-ssh-helper/default.nix
new file mode 100644
index 0000000000000..7e5d3dee75ac0
--- /dev/null
+++ b/pkgs/tools/security/vault-ssh-helper/default.nix
@@ -0,0 +1,48 @@
+{ stdenv, lib, fetchFromGitHub, buildGoModule, installShellFiles, nixosTests
+, makeWrapper
+, gawk
+, glibc
+}:
+
+buildGoModule rec {
+  pname = "vault-ssh-helper";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "vault-ssh-helper";
+    rev = "v${version}";
+    sha256 = "sha256-TY+0EqQW2vUh6JIDHI+98leOwBT9ZhsVTJL0FpZrXjo=";
+  };
+
+  vendorHash = null;
+
+  nativeBuildInputs = [ installShellFiles makeWrapper ];
+
+  tags = [ "vault-ssh-helper" ];
+
+  ldflags = [
+    "-s" "-w"
+    "-X github.com/hashicorp/vault-ssh-helper/sdk/version.GitCommit=${src.rev}"
+    "-X github.com/hashicorp/vault-ssh-helper/sdk/version.Version=${version}"
+    "-X github.com/hashicorp/vault-ssh-helper/sdk/version.VersionPrerelease="
+  ];
+
+  postInstall = ''
+    echo "complete -C $out/bin/vault-ssh-helper vault-ssh-helper" > vault-ssh-helper.bash
+    installShellCompletion vault-ssh-helper.bash
+  '' + lib.optionalString stdenv.isLinux ''
+    wrapProgram $out/bin/vault-ssh-helper \
+      --prefix PATH ${lib.makeBinPath [ gawk glibc ]}
+  '';
+
+  passthru.tests = { inherit (nixosTests) vault-ssh-helper; };
+
+  meta = with lib; {
+    description = "Vault SSH Agent is used to enable one time keys and passwords ";
+    homepage = "https://github.com/hashicorp/vault-ssh-helper";
+    license = licenses.mpl20;
+    changelog = "https://github.com/hashicorp/vault-ssh-helper/blob/v${version}/CHANGELOG.md";
+    maintainers = with maintainers; [ lpostula ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 707bc0064fa39..0a1af6754ba9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41465,6 +41465,8 @@ with pkgs;
 
   vault-medusa = callPackage ../tools/security/vault-medusa { };
 
+  vault-ssh-helper = callPackage ../tools/security/vault-ssh-helper { };
+
   vault-ssh-plus = callPackage ../tools/security/vault-ssh-plus { };
 
   vault-bin = callPackage ../tools/security/vault/vault-bin.nix { };
