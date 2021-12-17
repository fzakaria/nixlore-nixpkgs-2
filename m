From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-swag: 1.6.7 -> 1.7.1
Date: Fri, 17 Dec 2021 01:20:49 +0000
Message-ID: <137590.c996345342@nixpkgs.nixlore.dev>
In-Reply-To: <137590@nixpkgs.nixlore.dev>
References: <137590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137590#issuecomment-996345342
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@takeda ... I apologize for the long delay in responding. I'm taking a look at this. You prompted me to investigate the automatic update bot [`r-ryantm`](https://ryantm.github.io/nixpkgs-update/r-ryantm/#r-ryantm). I found this:

```
2021-12-07T01:14:30 [version] 
2021-12-07T01:14:30 [version] generic version rewriter does not support multiple hashes
2021-12-07T01:14:30 [rustCrateVersion] 
2021-12-07T01:14:30 [rustCrateVersion] No cargoSha256 found
2021-12-07T01:14:30 [golangModuleVersion] 
2021-12-07T01:14:31 [golangModuleVersion] Found old vendorSha256 = 1i2n2sz2hc89nf2fqfq3swldz0xwrnms4j9q0lrss5gm3bk49q7f
2021-12-07T01:14:40 [golangModuleVersion] Replaced vendorSha256 with sha256-7uBE5hr1Fa0zBThJoqvNvIPfKNcDO+yEswkxKL4WVsQ=
2021-12-07T01:14:49 [golangModuleVersion] Finished updating vendorSha256
2021-12-07T01:14:49 [updateScript] 
2021-12-07T01:14:49 [updateScript] skipping because derivation has no updateScript
2021-12-07T01:14:49 
2021-12-07T01:14:49 [quotedUrls]
2021-12-07T01:14:49 [quotedUrls] nothing found to replace
2021-12-07T01:14:49 Diff after rewrites:
diff --git a/pkgs/development/tools/go-swag/default.nix b/pkgs/development/tools/go-swag/default.nix
index 0a0eb41d613..9343c81027f 100644
--- a/pkgs/development/tools/go-swag/default.nix
+++ b/pkgs/development/tools/go-swag/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "go-swag";
-  version = "1.6.7";
+  version = "1.7.6";
 
   src = fetchFromGitHub {
     owner = "swaggo";
     repo = "swag";
     rev = "df209afeed2334a97c83aff34ea7abcad85c31f6";
-    sha256 = "17pmcfkcmgjvs4drs0fyhp2m39gw83s0ck3rdzdkgdhrbhva9ksx";
+    sha256 = "sha256-Xc+kNlwZtjfbb3lMBvRA/KVRxYXeAZ0b0Vu+yqZj9Z4=";
   };
 
-  vendorSha256 = "1i2n2sz2hc89nf2fqfq3swldz0xwrnms4j9q0lrss5gm3bk49q7f";
+  vendorSha256 = "sha256-7uBE5hr1Fa0zBThJoqvNvIPfKNcDO+yEswkxKL4WVsQ=";
 
   subPackages = [ "cmd/swag" ];
 

2021-12-07T01:14:49 Source url did not change. 

```
(https://r.ryantm.com/log/github/go-swag/2021-12-07.log)

Looking at [the bot docs](https://ryantm.github.io/nixpkgs-update/nixpkgs-maintainer-faq/#nixpkgs-maintainer-faq):
```
No updateScript and no version

If the derivation file has no version and no updateScript, it will fail.
```


I speculate that the only change needed to get this autoupdating is:
https://github.com/takeda/nixpkgs/blob/07d0e25b49ca818902bfa57bbef8bb57693979d2/pkgs/development/tools/go-swag/default.nix#L10

I found a PR that supports this theory: https://github.com/NixOS/nixpkgs/pull/132221

**Are you amenable to me opening a new PR that cherry-picks your commit adding the version variable?** This will be a good test of the bot.
