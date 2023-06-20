From: "christianparpart" <christianparpart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.3.1.200 -> 0.3.12.262
Date: Tue, 20 Jun 2023 21:13:18 +0000
Message-ID: <238711.c1599548631@nixpkgs.nixlore.dev>
In-Reply-To: <238711@nixpkgs.nixlore.dev>
References: <238711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238711#issuecomment-1599548631
X-GitHub-Login: christianparpart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> darwin failed with
>
> ```
> In file included from /tmp/nix-build-contour-0.3.12.262.drv-0/source/build/src/contour/display/ContourTerminalDisplay_autogen/mocs_compilation.cpp:2:
> In file included from /tmp/nix-build-contour-0.3.12.262.drv-0/source/build/src/contour/display/ContourTerminalDisplay_autogen/EWIEGA46WW/moc_TerminalWidget.cpp:9:
> In file included from /tmp/nix-build-contour-0.3.12.262.drv-0/source/build/src/contour/display/ContourTerminalDisplay_autogen/EWIEGA46WW/../../../../../../src/contour/displ>
> In file included from /tmp/nix-build-contour-0.3.12.262.drv-0/source/src/contour/TerminalSession.h:17:
> /tmp/nix-build-contour-0.3.12.262.drv-0/source/src/contour/Audio.h:11:14: fatal error: 'QtMultimedia/QAudioSink' file not found
>     #include <QtMultimedia/QAudioSink>
>              ^~~~~~~~~~~~~~~~~~~~~~~~~
> In file included from /tmp/nix-build-contour-0.3.12.262.drv-0/source/src/contour/display/TerminalWidget.cpp:16:
> In file included from /tmp/nix-build-contour-0.3.12.262.drv-0/source/src/contour/ContourGuiApp.h:18:
> In file included from /tmp/nix-build-contour-0.3.12.262.drv-0/source/src/contour/TerminalSessionManager.h:3:
> In file included from /tmp/nix-build-contour-0.3.12.262.drv-0/source/src/contour/TerminalSession.h:17:
> /tmp/nix-build-contour-0.3.12.262.drv-0/source/src/contour/Audio.h:11:14: fatal error: 'QtMultimedia/QAudioSink' file not found
>     #include <QtMultimedia/QAudioSink>
>              ^~~~~~~~~~~~~~~~~~~~~~~~~
> 1 error generated.
> ```
>
> for some reason

this may be because you may not have the Qt multimedia package (dev headers) installed on OS/X. I looked at the diff, it seems like you default to Qt6. If that turns out to be non-trivial on OS/X, I'd generally recommend to stick with Qt5 for the time being (just set the passed var to 5 instead of 6 and update the dependencies respectively).

EDIT: ps. I do not know much about NixOS and its packaging system, I just learned about you (great project idea, btw). So please bare with me, if there's something super obvious that I don't see.
