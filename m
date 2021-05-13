From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: logiops
Date: Thu, 13 May 2021 10:02:48 +0000
Message-ID: <122208.c840455701@nixpkgs.nixlore.dev>
In-Reply-To: <122208@nixpkgs.nixlore.dev>
References: <122208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122208#issuecomment-840455701
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I've just figured out how to stop CMake from trying to install that file, need to apply this patch:
```diff
diff --git i/src/logid/CMakeLists.txt w/src/logid/CMakeLists.txt
index 00ee796..c8300a5 100644
--- i/src/logid/CMakeLists.txt
+++ w/src/logid/CMakeLists.txt
@@ -96,10 +96,6 @@ if (SYSTEMD_FOUND AND "${SYSTEMD_SERVICES_INSTALL_DIR}" STREQUAL "")
     string(REGEX REPLACE "[ \t\n]+" "" SYSTEMD_SERVICES_INSTALL_DIR
            "${SYSTEMD_SERVICES_INSTALL_DIR}")
     configure_file(logid.service.cmake ${CMAKE_BINARY_DIR}/logid.service)
-    message(STATUS "systemd units will be installed at ${SYSTEMD_SERVICES_INSTALL_DIR}")
-    install(FILES ${CMAKE_BINARY_DIR}/logid.service
-            DESTINATION ${SYSTEMD_SERVICES_INSTALL_DIR}
-            COMPONENT cp)
 elseif(NOT SYSTEMD_FOUND AND SYSTEMD_SERVICES_INSTALL_DIR)
     message(FATAL_ERROR "systemd is not found w/ pkg-config but SYSTEMD_SERVICES_INSTALL_DIR is defined.")
 endif()
```
