From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.6.6 -> 2.7.1
Date: Tue, 29 Mar 2022 09:40:45 +0000
Message-ID: <166010.c1081653441@nixpkgs.nixlore.dev>
In-Reply-To: <166010@nixpkgs.nixlore.dev>
References: <166010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166010#issuecomment-1081653441
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about the darwin patch, but if I got it right, it's about not invoking macdeloyqt. This has been [moved](https://github.com/keepassxreboot/keepassxc/commit/ab153a24ec2d5963192db63076bc0be1afa3ad95) to `src/post_install/CMakeLists.txt`, so maybe something like this is required, too?

```patch
diff --git a/src/post_install/CMakeLists.txt b/src/post_install/CMakeLists.txt
index 359c891f..a6a061a3 100644
--- a/src/post_install/CMakeLists.txt
+++ b/src/post_install/CMakeLists.txt
@@ -1,7 +1,7 @@
 # The install commands in this subdirectory will be executed after all the install commands in the
 # current scope are ran. It is required for correct functtioning of macdeployqt.
 
-if(APPLE AND WITH_APP_BUNDLE)
+if(FALSE)
     # Run macdeloyqt on the main app and any extra binaries and plugins as specified by the
     # _MACDEPLOYQT_EXTRA_BINARIES global property.
     # All install(TARGETS) calls should have already been called.
```
