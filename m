From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddnet: 16.5 -> 16.7.2
Date: Thu, 26 Jan 2023 13:16:40 +0000
Message-ID: <212735.c1404994430@nixpkgs.nixlore.dev>
In-Reply-To: <212735@nixpkgs.nixlore.dev>
References: <212735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212735#issuecomment-1404994430
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to do the following:
```diff
--- a/src/base/system.cpp
+++ b/src/base/system.cpp
@@ -38,6 +38,9 @@
 #include <netdb.h>
 #include <netinet/in.h>
 #include <pthread.h>
+#if defined(CONF_PLATFORM_MACOS)
+#include <pthread/qos.h>
+#endif
 #include <sys/ioctl.h>
 #include <sys/socket.h>
 
```
But I don't think that should be necessary? Maybe there's something funny going on with our `<pthread.h>`.
