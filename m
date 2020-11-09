From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero: 0.17.1.1 -> 0.17.1.3
Date: Mon, 09 Nov 2020 20:10:16 +0000
Message-ID: <103208.c724250617@nixpkgs.nixlore.dev>
In-Reply-To: <103208@nixpkgs.nixlore.dev>
References: <103208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103208#issuecomment-724250617
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They just released another update: 0.17.1.4. I would wait untile one is marked as "latest release" before updating the package here. In any case, I found out what's the cause of the crash but I don't really understand the issue.
Apply this patch and it should fix the build. For some reason this is duplicating every path in the CMAKE_PREFIX_PATH, resulting in a huge gcc command line.
```
diff --git a/CMakeLists.txt b/CMakeLists.txt
index 9edb9c6b..3eb38aa9 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -221,10 +221,6 @@ if(APPLE)
 endif()
 
 if(UNIX)
-  if(NOT CMAKE_PREFIX_PATH AND DEFINED ENV{CMAKE_PREFIX_PATH})
-    message(STATUS "Using CMAKE_PREFIX_PATH environment variable: '$ENV{CMAKE_PREFIX_PATH}'")
-    set(CMAKE_PREFIX_PATH $ENV{CMAKE_PREFIX_PATH})
-  endif()
   if(APPLE AND NOT CMAKE_PREFIX_PATH)
     execute_process(COMMAND brew --prefix qt5 OUTPUT_VARIABLE QT5_DIR OUTPUT_STRIP_TRAILING_WHITESPACE)
     list(APPEND CMAKE_PREFIX_PATH ${QT5_DIR})

```
