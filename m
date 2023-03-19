From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: 3.0.0 -> 4.0.2
Date: Sun, 19 Mar 2023 17:57:50 +0000
Message-ID: <222051.c1475346903@nixpkgs.nixlore.dev>
In-Reply-To: <222051@nixpkgs.nixlore.dev>
References: <222051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222051#issuecomment-1475346903
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partway through a nixpkgs-review currently. I got these errors so far:
```
error: builder for '/nix/store/hf081ch03dig47sabjchqswz9jpljc4f-transmission-4.0.2.drv' failed with exit code 1;
       last 10 log lines:
       > -- Checking for modules 'gtkmm-3.0>=3.24.0;glibmm-2.4>=2.60.0;giomm-2.4>=2.26.0'
       > --   No package 'gtkmm-3.0' found
       > --   No package 'glibmm-2.4' found
       > --   No package 'giomm-2.4' found
       > CMake Error at CMakeLists.txt:304 (message):
       >   GTK is required but wasn't found
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/source/build/CMakeFiles/CMakeOutput.log".
       For full logs, run 'nix log /nix/store/hf081ch03dig47sabjchqswz9jpljc4f-transmission-4.0.2.drv'.
error: builder for '/nix/store/5inv8qk99vfgrn9hkkmrardkckk0p77b-torrential-2.0.1.drv' failed with exit code 1;
       last 10 log lines:
       >                  from src/com.github.davidmhewitt.torrential.p/Dialogs/FileSelectDialog.c:32:
       > /nix/store/iwn3lazhagb72wyrdnjbzqf9n847p5xm-transmission-4.0.2/include/transmission/tr-macros.h:8:10: fatal error: array: No such file or directory
       >     8 | #include <array>
       >       |          ^~~~~~~
       > compilation terminated.
       > [21/29] Compiling C object src/com.github.davidmhewitt.torrential.p/meson-generated_Widgets_MultiInfoBar.c.o
       > [22/29] Compiling C object src/com.github.davidmhewitt.torrential.p/meson-generated_Application.c.o
       > [23/29] Compiling C object src/com.github.davidmhewitt.torrential.p/meson-generated_PreferencesWindow.c.o
       > [24/29] Compiling C object src/com.github.davidmhewitt.torrential.p/meson-generated_Widgets_TorrentListBox.c.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/5inv8qk99vfgrn9hkkmrardkckk0p77b-torrential-2.0.1.drv'.
```
and
```
gabriel@pop-os:~$ nix log /nix/store/m8c8lflndjdd9sn7kn56prrv4jv9gn1y-transmission-4.0.2.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/5j1vldd97kj17yj6r1hzrx8fchx81r86-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/qg0rz02hmg3crch8fhjm305lj7xj2jq8-transmission_pdeathsig.patch
can't find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- a/daemon/daemon.c
|+++ b/daemon/daemon.c
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
2 out of 2 hunks ignored
```
I'm on  x86_64-linux Pop!_OS
