From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitter: patch source version/rev/url into about
Date: Tue, 08 Nov 2022 07:23:47 +0000
Message-ID: <200098.rc1016223342@nixpkgs.nixlore.dev>
In-Reply-To: <200098.patch.3635e03479e5@nixpkgs.nixlore.dev>
References: <200098@nixpkgs.nixlore.dev> <200098.patch.3635e03479e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200098#discussion_r1016223342
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nitter/nitter-version.patch b/pkgs/servers/nitter/nitter-version.patch
> @@ -0,0 +1,17 @@
> [...]
> +--- a/src/views/about.nim
> ++++ b/src/views/about.nim
> +@@ -3,10 +3,8 @@ import os, strformat
> + import karax/[karaxdsl, vdom]
> + 
> + const
> +-  date = staticExec("git show -s --format=\"%cd\" --date=format:\"%Y.%m.%d\"")
> +-  hash = staticExec("git show -s --format=\"%h\"")

is there a reason to patch all 4 lines rather than patching only date and hash?

```diff
-  date = staticExec("git show -s --format=\"%cd\" --date=format:\"%Y.%m.%d\"")
-  hash = staticExec("git show -s --format=\"%h\"")
+  date = "@version@"
+  hash = "@rev@"
```
