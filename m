From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hetzner-api-dyndns: init at 1.2
Date: Tue, 30 May 2023 10:08:40 +0000
Message-ID: <234979.patch.b333c4feb879@nixpkgs.nixlore.dev>
In-Reply-To: <234979@nixpkgs.nixlore.dev>
References: <234979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234979/commits/b333c4feb87924114124631bec66cd8292401ea5
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dyndns/hetzner-api-dyndns/default.nix     | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/networking/dyndns/hetzner-api-dyndns/default.nix

diff --git a/pkgs/applications/networking/dyndns/hetzner-api-dyndns/default.nix b/pkgs/applications/networking/dyndns/hetzner-api-dyndns/default.nix
new file mode 100644
index 000000000000..d2089e226fd4
--- /dev/null
+++ b/pkgs/applications/networking/dyndns/hetzner-api-dyndns/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, fetchFromGitHub
+, stdenv
+, makeWrapper
+, curl
+, dnsutils
+, jq
+, gawk
+}:
+
+stdenv.mkDerivation (self: {
+  pname = "hetzner-api-dyndns";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    owner = "FarrowStrange";
+    repo = self.pname;
+    rev = "v${self.version}";
+    hash = "sha256-8YROWePYAQ/R+C9MwxqiJm++du9WhbmlPMnU7ByyP5w=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin;
+    cp dyndns.sh $out/bin/hetzner-dyndns
+    chmod +x $out/bin/hetzner-dyndns
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/hetzner-dyndns --prefix PATH : ${lib.makeBinPath [ curl dnsutils jq gawk ]}
+  '';
+
+  meta = with lib; {
+    description = "small script to dynamically update DNS records using the Hetzner DNS-API";
+    homepage = "https://github.com/FarrowStrange/hetzner-api-dyndns";
+    changelog = "https://github.com/FarrowStrange/hetzner-api-dyndns/releases/tag/v${self.version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ e1mo];
+    platforms = platforms.unix;
+    mainProgram = "hetzner-dyndns";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad848496a9ca..d6877849f48f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28398,6 +28398,8 @@ with pkgs;
 
   hetzner-kube = callPackage ../applications/networking/cluster/hetzner-kube { };
 
+  hetzner-api-dyndns = callPackage ../applications/networking/dyndns/hetzner-api-dyndns { };
+
   hicolor-icon-theme = callPackage ../data/icons/hicolor-icon-theme { };
 
   hannom = callPackage ../data/fonts/hannom { };
