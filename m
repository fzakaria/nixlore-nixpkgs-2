From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: find-tarballs.nix not including patches
Date: Fri, 26 Aug 2022 13:02:37 +0000
Message-ID: <186831.c1228460614@nixpkgs.nixlore.dev>
In-Reply-To: <186831@nixpkgs.nixlore.dev>
References: <186831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186831#issuecomment-1228460614
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found why patches are skipped, they have "postFetch" attribute that has to be run to obtain the same file expected by nix.

By applying this diff, patches are included in the result, but they won't have the expected checksum before applying postFetch on it. I don't know how to apply postFetch on the result right now.

```
diff --git a/maintainers/scripts/find-tarballs.nix b/maintainers/scripts/find-tarballs.nix
index 990185bbb3b..942f9a5a823 100644
--- a/maintainers/scripts/find-tarballs.nix
+++ b/maintainers/scripts/find-tarballs.nix
@@ -19,7 +31,7 @@ let
   fetchurlDependencies =
     filter
       (drv: drv.outputHash or "" != "" && drv.outputHashMode or "flat" == "flat"
-          && drv.postFetch or "" == "" && (drv ? url || drv ? urls))
+         && (drv ? url || drv ? urls))
       dependencies;
```
