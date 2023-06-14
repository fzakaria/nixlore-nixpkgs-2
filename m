From: =?utf-8?q?Albin_Otterh=C3=A4ll?= <dev@a12l.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] connect-kak: make scripts available in $PATH
Date: Wed, 14 Jun 2023 22:22:13 +0000
Message-ID: <237837.patch.292147b61f7a@nixpkgs.nixlore.dev>
In-Reply-To: <237837@nixpkgs.nixlore.dev>
References: <237837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237837/commits/292147b61f7a584f0f3ffa1b05456630ca8ce318
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scripts `kak-desktop` and `kak-shell` make it easier to connect to
different Kakoune sessions from the shell. For this to work they need to
be in $PATH. For them to be available in $PATH they need to be located
in the $out/bin dir.
---
 .../editors/kakoune/plugins/overrides.nix     | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/overrides.nix b/pkgs/applications/editors/kakoune/plugins/overrides.nix
index fb1287ba490b..3f60c47b6db2 100644
--- a/pkgs/applications/editors/kakoune/plugins/overrides.nix
+++ b/pkgs/applications/editors/kakoune/plugins/overrides.nix
@@ -19,6 +19,35 @@ self: super: {
     meta.homepage = "https://gitlab.com/FlyingWombat/case.kak";
   };
 
+  connect-kak = buildKakounePluginFrom2Nix {
+    pname = "connect-kak";
+    version = "2021-02-24";
+    src = fetchFromGitHub {
+      owner = "kakounedotcom";
+      repo = "connect.kak";
+      rev = "a536605a208149eed58986bda54f3dda215dfe61";
+      sha256 = "1svw64zk28sn271vjyzvq21zaln13vnx59rxnxah6adq8n5nkr4a";
+    };
+
+    postInstall = ''
+      target=$out/share/kak/autoload/plugins/connect-kak
+
+      # Remove the missplaced bin directory
+      rm -r $target/bin
+
+      # Copy the bin directory to the correct path
+      cp -r ./bin $out
+    '';
+
+    meta = with lib; {
+      description = "Make it easy managing Kakoune sessions";
+      homepage = "https://github.com/kakounedotcom/connect.kak";
+      license = licenses.unlicense;
+      maintainers = with maintainers; [ a12l ];
+      platforms = platforms.all;
+    };
+  };
+
   fzf-kak = super.fzf-kak.overrideAttrs(oldAttrs: rec {
     preFixup = ''
       if [[ -x "${fzf}/bin/fzf" ]]; then
