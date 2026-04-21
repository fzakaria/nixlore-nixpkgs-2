From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eget: drop
Date: Tue, 21 Apr 2026 05:31:51 +0000
Message-ID: <511984.patch.51b176581942@nixpkgs.nixlore.dev>
In-Reply-To: <511984@nixpkgs.nixlore.dev>
References: <511984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511984/commits/51b176581942e50884fbfbb10d282e8b53456e83
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eg/eget/package.nix | 56 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/by-name/eg/eget/package.nix

diff --git a/pkgs/by-name/eg/eget/package.nix b/pkgs/by-name/eg/eget/package.nix
deleted file mode 100644
index c518330c8637..000000000000
--- a/pkgs/by-name/eg/eget/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-  pandoc,
-  installShellFiles,
-  nix-update-script,
-  testers,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "eget";
-  version = "1.3.4";
-
-  src = fetchFromGitHub {
-    owner = "zyedidia";
-    repo = "eget";
-    tag = "v${finalAttrs.version}";
-    sha256 = "sha256-jhVUYyp6t5LleVotQQme07IJVdVnIOVFFtKEmzt8e2k=";
-  };
-
-  vendorHash = "sha256-A3lZtV0pXh4KxINl413xGbw2Pz7OzvIQiFSRubH428c=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.Version=v${finalAttrs.version}"
-  ];
-
-  nativeBuildInputs = [
-    pandoc
-    installShellFiles
-  ];
-
-  postInstall = ''
-    rm $out/bin/{test,tools}
-    pandoc man/eget.md -s -t man -o eget.1
-    installManPage eget.1
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      command = "eget -v";
-      version = "v${finalAttrs.version}";
-    };
-  };
-
-  meta = {
-    description = "Easily install prebuilt binaries from GitHub";
-    homepage = "https://github.com/zyedidia/eget";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ zendo ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a140fabc2217..b06310b0b68c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -775,6 +775,7 @@ mapAliases {
   ec2-utils = throw "'ec2-utils' has been renamed to/replaced by 'amazon-ec2-utils'"; # Converted to throw 2025-10-27
   ecryptfs = throw "'ecryptfs' has been removed due to lack of maintenance. Consider using 'fscrypt' or 'gocryptfs' instead."; # Added 2026-01-14
   edid-decode = v4l-utils; # Added 2025-06-20
+  eget = throw "'eget' has been removed due to lack of maintenance upstream. Consider using 'ghgrab' instead."; # Added 2026-10-13
   eidolon = throw "eidolon was removed as it is unmaintained upstream."; # Added 2025-05-28
   eintopf = throw "'eintopf' has been renamed to/replaced by 'lauti'"; # Converted to throw 2025-10-27
   electron-chromedriver_35 = throw "electron-chromedriver_35 has been removed in favor of newer versions"; # Added 2025-11-10
