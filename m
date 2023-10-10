From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.3.1.200 -> 0.3.12.262
Date: Tue, 10 Oct 2023 20:35:29 +0000
Message-ID: <238711.rc1353301342@nixpkgs.nixlore.dev>
In-Reply-To: <238711.patch.1769cf416ed5@nixpkgs.nixlore.dev>
References: <238711@nixpkgs.nixlore.dev> <238711.patch.1769cf416ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238711#discussion_r1353301342
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/contour/contour-cmakelists.diff b/pkgs/applications/terminal-emulators/contour/contour-cmakelists.diff
> @@ -0,0 +1,20 @@
> [...]
> +    find_package(Qt5 COMPONENTS Gui Widgets REQUIRED)  # apt install qtbase5-dev libqt5gui5
> + endif()
> +@@ -31,7 +31,7 @@ endif()
> + target_include_directories(ContourTerminalDisplay PRIVATE "${CMAKE_CURRENT_BINARY_DIR}/../..")
> + target_link_libraries(ContourTerminalDisplay vtrasterizer)
> + if(CONTOUR_QT_VERSION EQUAL "6")
> +-    target_link_libraries(ContourTerminalDisplay Qt6::Core Qt6::Gui Qt6::OpenGL Qt6::OpenGLWidgets Qt6::Widgets)
> ++    target_link_libraries(ContourTerminalDisplay Qt6::Core Qt6::Gui Qt6::OpenGL Qt6::OpenGLWidgets Qt6::Widgets Qt6::Multimedia)

Could the missing `Qt6::Multimedia` dependency patch be sent upstream if it's actually required?
