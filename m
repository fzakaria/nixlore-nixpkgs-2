From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sing-box: 1.2.0 -> 1.2.1
Date: Mon, 27 Mar 2023 01:20:12 +0000
Message-ID: <223321.c1484327729@nixpkgs.nixlore.dev>
In-Reply-To: <223321@nixpkgs.nixlore.dev>
References: <223321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223321#issuecomment-1484327729
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you setup nix-update-script?
```patch
diff --git a/pkgs/tools/networking/sing-box/default.nix b/pkgs/tools/networking/sing-box/default.nix
index 977692cd925..f09e53e264f 100644
--- a/pkgs/tools/networking/sing-box/default.nix
+++ b/pkgs/tools/networking/sing-box/default.nix
@@ -4,6 +4,7 @@
 , fetchFromGitHub
 , installShellFiles
 , buildPackages
+, nix-update-script
 }:
 
 buildGoModule rec {
@@ -51,6 +52,8 @@ buildGoModule rec {
       --zsh  <(${emulator} $out/bin/sing-box completion zsh )
   '';
 
+  passthru.updateScript = nix-update-script {};
+
   meta = with lib;{
     homepage = "https://sing-box.sagernet.org";
     description = "The universal proxy platform";
```
