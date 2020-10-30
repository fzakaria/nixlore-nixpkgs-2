From: "dsx" <dsx@droidnest.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] Add step-ca 0.15.5
Date: Fri, 30 Oct 2020 04:35:15 +0000
Message-ID: <102131.patch.497ce9ee1c24@nixpkgs.nixlore.dev>
In-Reply-To: <102131@nixpkgs.nixlore.dev>
References: <102131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102131/commits/497ce9ee1c249dd0ccb8203fe757435462293197
X-GitHub-Login: dsx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/step-ca/0.15.nix | 38 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/security/step-ca/0.15.nix

diff --git a/pkgs/tools/security/step-ca/0.15.nix b/pkgs/tools/security/step-ca/0.15.nix
new file mode 100644
index 000000000000..dfcd94c10ea1
--- /dev/null
+++ b/pkgs/tools/security/step-ca/0.15.nix
@@ -0,0 +1,38 @@
+{ lib, buildGoModule, buildGoPackage, fetchFromGitHub }:
+let
+  sha256 = "01y4wi6j1frfpd6ndwrxw4sr9rwhj8m96mvp76rnszzwgvlydgd4";
+  vendorSha256 = "1is4rvga3anmzqqd1bmdw3014lxrvnm19jrfpyvmdqh7pc7cm4i5";
+  version = "0.15.5";
+in
+buildGoModule {
+  pname = "step-ca";
+  version = version;
+
+  src = fetchFromGitHub {
+    owner = "smallstep";
+    repo = "certificates";
+    rev = "v${version}";
+    sha256 = sha256;
+  };
+
+  goPackagePath = "github.com/smallstep/certificates";
+  vendorSha256 = vendorSha256;
+
+  buildPhase = ''
+    runHook preBuild
+    CGO_ENABLED=0 go build -v -o bin/step-ca -ldflags='-w -X "main.Version=${version}" -X "main.BuildTime=1969-12-31 00:00 UTC"' github.com/smallstep/certificates/cmd/step-ca
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -v bin/* $out/bin
+  '';
+
+  meta = with lib; {
+    description = "A private certificate authority (X.509 & SSH) & ACME server for secure automated certificate management, so you can use TLS everywhere & SSO for SSH";
+    homepage = "https://smallstep.com/certificates/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ cmcdragonkai ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e85382c7891b..d5a3cb389234 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2518,6 +2518,8 @@ in
 
   step-ca = callPackage ../tools/security/step-ca { };
 
+  step-ca_0_15 = callPackage ../tools/security/step-ca/0.15.nix { };
+
   step-cli = callPackage ../tools/security/step-cli { };
 
   string-machine = callPackage ../applications/audio/string-machine { };
