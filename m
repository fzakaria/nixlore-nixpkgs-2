From: "Quantenzitrone" <quantenzitrone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] asciiquarium-transparent: init at unstable-2023-02-19
Date: Tue, 05 Sep 2023 14:49:39 +0000
Message-ID: <253439.patch.2a6458ced9a8@nixpkgs.nixlore.dev>
In-Reply-To: <253439@nixpkgs.nixlore.dev>
References: <253439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253439/commits/2a6458ced9a8189c28f7e6a7a92904799c1f4c4f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../as/asciiquarium-transparent/package.nix   | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/as/asciiquarium-transparent/package.nix

diff --git a/pkgs/by-name/as/asciiquarium-transparent/package.nix b/pkgs/by-name/as/asciiquarium-transparent/package.nix
new file mode 100644
index 0000000000000..84eaabae83d75
--- /dev/null
+++ b/pkgs/by-name/as/asciiquarium-transparent/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  perlPackages,
+  ...
+}:
+stdenv.mkDerivation {
+  pname = "asciiquarium-transparent";
+  version = "unstable-2023-02-19";
+  src = fetchFromGitHub {
+    owner = "nothub";
+    repo = "asciiquarium";
+    rev = "653cd99a611080c776d18fc7991ae5dd924c72ce";
+    hash = "sha256-72LRFydbObFDXJllmlRjr5O8qjDqtlp3JunE3kwb5aU=";
+  };
+  nativeBuildInputs = [makeWrapper];
+  buildInputs = [perlPackages.perl];
+  installPhase = ''
+    mkdir -p $out/bin
+    cp asciiquarium $out/bin/asciiquarium
+    wrapProgram $out/bin/asciiquarium --set PERL5LIB ${perlPackages.makeFullPerlPath [perlPackages.TermAnimation]}
+  '';
+  meta = with lib; {
+    description = mdDoc ''
+      Asciiquarum with a few patches
+    '';
+    mainProgram = "asciiquarium";
+    homepage = "https://github.com/nothub/asciiquarium";
+    license = with licenses; [gpl2Only];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [quantenzitrone];
+  };
+}
