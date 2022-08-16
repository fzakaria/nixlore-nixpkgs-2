From: "Georges" <georges.alkhouri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Tue, 16 Aug 2022 05:20:44 +0000
Message-ID: <186894.patch.397ad93dd379@nixpkgs.nixlore.dev>
In-Reply-To: <186894@nixpkgs.nixlore.dev>
References: <186894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186894/commits/397ad93dd379d33205f7a6522dc3088a135f2ce2
X-GitHub-Login: GeorgesAlkhouri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mostly Void <dit7ya@users.noreply.github.com>
Co-authored-by: Dee Anzorge <DeeUnderscore@users.noreply.github.com>
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/doggo/default.nix | 84 ++++++++++++-------------
 1 file changed, 40 insertions(+), 44 deletions(-)

diff --git a/pkgs/tools/networking/doggo/default.nix b/pkgs/tools/networking/doggo/default.nix
index 713cc38edf1e..9b8bf0fb2ce4 100644
--- a/pkgs/tools/networking/doggo/default.nix
+++ b/pkgs/tools/networking/doggo/default.nix
@@ -1,48 +1,44 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  runCommand,
-  installShellFiles,
-}: let
-  buildDate = "2022-08-15T21:36:49";
-  buildCommit = "2cf9e7b";
-in
-  with lib;
-    buildGoModule rec {
-      pname = "doggo";
-      version = "0.5.4";
-      vendorSha256 = "sha256-pyzu89HDFrMQqYJZC2vdqzOc6PiAbqhaTgYakmN0qj8=";
-      src = fetchFromGitHub {
-        owner = "mr-karan";
-        repo = "doggo";
-        rev = "v0.5.4";
-        sha256 = "sha256-6jNs8vigrwKk47Voe42J9QYMTP7KnNAtJ5vFZTUW680=";
-      };
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+}:
 
-      nativeBuildInputs = [installShellFiles];
-      subPackages = ["cmd/doggo"];
+buildGoModule rec {
+  pname = "doggo";
+  version = "0.5.4";
 
-      ldflags = [
-        "-w -s"
-        "-X main.buildVersion=${buildCommit}"
-        "-X main.buildDate=${buildDate}"
-      ];
+  src = fetchFromGitHub {
+    owner = "mr-karan";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-6jNs8vigrwKk47Voe42J9QYMTP7KnNAtJ5vFZTUW680=";
+  };
 
-      postInstall = ''
-        installShellCompletion --cmd doggo --fish --name doggo.fish completions/doggo.fish
-        installShellCompletion --cmd doggo --zsh --name _doggo completions/doggo.zsh
-      '';
+  vendorSha256 = "sha256-pyzu89HDFrMQqYJZC2vdqzOc6PiAbqhaTgYakmN0qj8=";
+  nativeBuildInputs = [ installShellFiles ];
+  subPackages = [ "cmd/doggo" ];
 
-      meta = {
-        homepage = "https://github.com/mr-karan/doggo";
-        description = "Command-line DNS Client for Humans. Written in Golang";
-        longDescription = ''
-          doggo is a modern command-line DNS client (like dig) written in Golang.
-          It outputs information in a neat concise manner and supports protocols like DoH, DoT, DoQ, and DNSCrypt as well
-        '';
-        license = licenses.gpl3Only;
-        platforms = platforms.linux;
-        maintainers = with maintainers; [georgesalkhouri];
-      };
-    }
+  ldflags = [
+    "-w -s"
+    "-X main.buildVersion=v${version}"
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd doggo \
+      --fish --name doggo.fish completions/doggo.fish \
+      --zsh --name _doggo completions/doggo.zsh
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/mr-karan/doggo";
+    description = "Command-line DNS Client for Humans. Written in Golang";
+    longDescription = ''
+      doggo is a modern command-line DNS client (like dig) written in Golang.
+      It outputs information in a neat concise manner and supports protocols like DoH, DoT, DoQ, and DNSCrypt as well
+    '';
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ georgesalkhouri ];
+  };
+}
