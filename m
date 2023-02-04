From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: respect nix hardening flags when setting buildmode
Date: Sat, 04 Feb 2023 21:25:19 +0000
Message-ID: <213480.c1416853593@nixpkgs.nixlore.dev>
In-Reply-To: <213480@nixpkgs.nixlore.dev>
References: <213480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213480#issuecomment-1416853593
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/development/tools/misc/editorconfig-checker/default.nix b/pkgs/development/tools/misc/editorconfig-checker/default.nix
index 1649031a7e7..8595bbd9c03 100644
--- a/pkgs/development/tools/misc/editorconfig-checker/default.nix
+++ b/pkgs/development/tools/misc/editorconfig-checker/default.nix
@@ -19,6 +19,8 @@ buildGoModule rec {
 
   ldflags = [ "-X main.version=${version}" ];
 
+  hardeningEnable = [ "pie" ];
+
   postInstall = ''
     installManPage docs/editorconfig-checker.1
   '';

```
