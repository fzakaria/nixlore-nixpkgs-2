From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alterx: init at 0.0.1
Date: Tue, 04 Apr 2023 13:28:14 +0000
Message-ID: <224645.r1370985035@nixpkgs.nixlore.dev>
In-Reply-To: <224645@nixpkgs.nixlore.dev>
References: <224645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224645#pullrequestreview-1370985035
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure the update flags are broken
```
❯ result/bin/alterx -h
[...]

UPDATE:
   -up, -update                 update alterx to latest version
   -duc, -disable-update-check  disable automatic alterx update check
```
https://github.com/projectdiscovery/alterx/blob/29f4ad1576033f183f8e35757d09909a1a6ed57a/internal/runner/runner.go#L59-L62

Played a bit around with the version patched to `v0.0.0`
```diff
diff --git a/internal/runner/banner.go b/internal/runner/banner.go
index fa62427..0e42847 100644
--- a/internal/runner/banner.go
+++ b/internal/runner/banner.go
@@ -12,7 +12,7 @@ var banner = (`
 /_/ |_/_/\__/\__/_/ /_/|_|  				 
 `)
 
-var version = "v0.0.1"
+var version = "v0.0.0"
 
 // showBanner is used to show the banner to the user
 func showBanner() {

```
```
❯ echo "example.com" | result/bin/alterx

   ___   ____          _  __
  / _ | / / /____ ____| |/_/
 / __ |/ / __/ -_) __/>  <  
/_/ |_/_/\__/\__/_/ /_/|_|  				

		projectdiscovery.io

[INF] Current alterx version v0.0.0 (outdated)
```
```
❯ result/bin/alterx -update

   ___   ____          _  __
  / _ | / / /____ ____| |/_/
 / __ |/ / __/ -_) __/>  <  
/_/ |_/_/\__/\__/_/ /_/|_|  				

		projectdiscovery.io

[updater] update of alterx 0.0.0 -> 0.0.1 failed , insufficient permission detected got: open /nix/store/y38yl02j8mqp8lp3qb5l95pwaynxbxkd-alterx-0.0.1/bin/.alterx.check-perm: read-only file system
```
But I guess the same applies to most packages from https://github.com/projectdiscovery/ packaged in nixpkgs /shrug

Not blocking.
