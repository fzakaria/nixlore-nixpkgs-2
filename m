From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.20
Date: Fri, 03 Feb 2023 03:16:42 +0000
Message-ID: <208706.c1414778203@nixpkgs.nixlore.dev>
In-Reply-To: <208706@nixpkgs.nixlore.dev>
References: <208706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208706#issuecomment-1414778203
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Do they just need an updated hash?

Probably not, the build needs to be adjusted and then the vendor hash doesn't change. e.g.
```diff
diff --git a/pkgs/tools/text/shfmt/default.nix b/pkgs/tools/text/shfmt/default.nix
index a4cdcaa6121..54e39c3be63 100644
--- a/pkgs/tools/text/shfmt/default.nix
+++ b/pkgs/tools/text/shfmt/default.nix
@@ -19,7 +19,7 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles scdoc ];
 
-  postBuild = ''
+  preInstall = ''
     scdoc < cmd/shfmt/shfmt.1.scd > shfmt.1
     installManPage shfmt.1
   '';

```
