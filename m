From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glog: 0.4.0 -> 0.5.0, also enable tests
Date: Thu, 04 Nov 2021 00:44:35 +0000
Message-ID: <144561.c960343946@nixpkgs.nixlore.dev>
In-Reply-To: <144561@nixpkgs.nixlore.dev>
References: <144561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144561#issuecomment-960343946
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is enough to fix it:

```diff
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -868,7 +868,7 @@ configure_file (\"${CMAKE_CURRENT_SOURCE_DIR}/glog-modules.cmake.in\"
 file (INSTALL
   \"${CMAKE_CURRENT_BINARY_DIR}${CMAKE_FILES_DIRECTORY}/CMakeTmp/glog-modules.cmake\"
   DESTINATION
-  \"\${CMAKE_INSTALL_PREFIX}/${_glog_CMake_INSTALLDIR}\")
+  \"${_glog_CMake_INSTALLDIR}\")
 "
   COMPONENT Development
 )
```

If a relative DESTINATION is given, it's assumed to be relative to the install prefix. So this is more correct anyway, and upstreamable as-is.
