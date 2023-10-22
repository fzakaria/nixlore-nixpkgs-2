From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.3.1.200 -> 0.3.12.262
Date: Sun, 22 Oct 2023 04:24:52 +0000
Message-ID: <238711.rc1367834215@nixpkgs.nixlore.dev>
In-Reply-To: <238711.rc1353301342@nixpkgs.nixlore.dev>
References: <238711@nixpkgs.nixlore.dev> <238711.rc1353301342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238711#discussion_r1367834215
X-GitHub-Login: moni-dz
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

~~Wouldn't hurt, it's only required on Darwin for some reason.~~
Seems it's already fixed upstream.
