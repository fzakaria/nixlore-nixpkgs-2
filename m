From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Sun, 21 Nov 2021 22:33:34 +0000
Message-ID: <122420.c974909756@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-974909756
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: oh, I was beaten to it. :)

@willcohen the Windows cross build failures are happening because when building for platforms that aren't Linux or Darwin, [`have_virtfs` is never defined](https://gitlab.com/wwcohen/qemu/-/blob/9c9f9df77c34aa0d88237edebfcd2b474910d3c3/meson.build#L1386-1393).

Here's the fix:
```diff
diff --git a/meson.build b/meson.build
index 7f2c9722b6..32179908d0 100644
--- a/meson.build
+++ b/meson.build
@@ -1383,13 +1383,7 @@ endif
 have_host_block_device = (targetos != 'darwin' or
     cc.has_header('IOKit/storage/IOMedia.h'))
 
-if targetos == 'linux'
-  have_virtfs = (have_system and
-      libattr.found() and
-      libcap_ng.found())
-elif targetos == 'darwin'
-  have_virtfs = have_system
-endif
+have_virtfs = have_system and (targetos == 'darwin' or (targetos == 'linux' and libattr.found() and libcap_ng.found()))
 
 have_virtfs_proxy_helper = targetos == 'linux' and have_virtfs and have_tools
```
Signed-off-by: Alyssa Ross <hi@alyssa.is>

That line is a bit long, so maybe it should be broken onto multiple lines — I didn't really look into whether there are conventions around that in QEMU's Meson.  You'll want to include my Signed-off-by in whatever patch you add that to when you resubmit.
