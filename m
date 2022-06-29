From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hilbish: out-of-date & outdated platforms
Date: Wed, 29 Jun 2022 17:59:17 +0000
Message-ID: <179596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179596
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: hilbish I guess? dunno how to use `nix search`
current version: 1.0.4
desired version: [1.2.0](https://github.com/Rosettea/Hilbish/releases/tag/v1.2.0)

###### Notify maintainers
maintainers: @fortuneteller2k 

###### Note for maintainers

Please tag this issue in your PR.

---

I tried to update it myself:
```diff
diff --git a/pkgs/shells/hilbish/default.nix b/pkgs/shells/hilbish/default.nix
index c3f5d3516cb..fd7493d6e55 100644
--- a/pkgs/shells/hilbish/default.nix
+++ b/pkgs/shells/hilbish/default.nix
@@ -2,17 +2,17 @@
 
 buildGoModule rec {
   pname = "hilbish";
-  version = "1.0.4";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "Rosettea";
     repo = "Hilbish";
     rev = "v${version}";
-    sha256 = "sha256-JVAyE6iSfRres2YalQF3CWK5Jtn5HoW6p6RHVbwzoVQ=";
+    sha256 = "sha256-n4+qUCbjqxLmGuCQ0QTscJ3me0UZUP/7ggvGp1pNkfg=";
     fetchSubmodules = true;
   };
 
-  vendorSha256 = "sha256-Bmst1oJMuSXGvL8Syw6v2BqrbO5McHKkTufFs6iuxzs=";
+  vendorSha256 = "sha256-j7YAt7+kUJXdd/9LaRZny3MxYdd+0n5G3AffeDMo5DY=";
 
   ldflags = [
     "-s"
```

But that's not enough to get it to build and I have no experience with Golang stuff:
```console
Building subPackage ./cmd/docgen
internal/lazyregexp
go/token
net/url
text/template/parse
go/scanner
go/ast
text/template
go/internal/typeparams
go/parser
go/doc
hilbish/cmd/docgen
Building subPackage ./golibs/bait
Building subPackage ./golibs/commander
Building subPackage ./golibs/fs
Building subPackage ./golibs/terminal
Building subPackage ./readline
main module (hilbish) does not contain package hilbish/readline
error: builder for '/nix/store/746nwr4bqx10vk8lag0dgbn4y1gy53b4-hilbish-1.2.0.drv' failed with exit code 1;
```

Also:

https://github.com/NixOS/nixpkgs/blob/f14b6f553a7721b963cf10048adf35d08d5d0253/pkgs/shells/hilbish/default.nix#L42

This is outdated. [Release 1.0.0 added official support for Darwin & Windows](https://github.com/Rosettea/Hilbish/blob/587d08773f7c11e71b66fad1b8cb78adcf5cd33e/CHANGELOG.md#100---2022-03-06), and the releases have pre-compiled builds for both of them as well:

![Bildschirmfoto von 2022-06-29 19-49-48](https://user-images.githubusercontent.com/23431373/176503560-66fdfd30-c0db-413a-bbcd-d609d26d8827.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179596
