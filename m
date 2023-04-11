From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] path-of-building: init at 2.28.0-unstable-2023-04-09
Date: Tue, 11 Apr 2023 08:57:08 +0000
Message-ID: <225391.rc1162506567@nixpkgs.nixlore.dev>
In-Reply-To: <225391.patch.23f175d977e6@nixpkgs.nixlore.dev>
References: <225391@nixpkgs.nixlore.dev> <225391.patch.23f175d977e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225391#discussion_r1162506567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/path-of-building/default.nix b/pkgs/games/path-of-building/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Offline build planner for Path of Exile";
> +    homepage = "https://pathofbuilding.community/";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.k900 ];
> +    mainProgram = "pobfrontend";

Maybe we just mark darwin as broken?

```
The Meson build system
Version: 1.0.0
Source dir: /private/tmp/nix-build-path-of-building-2.27.2-unstable-2023-04-09.drv-0/source
Build dir: /private/tmp/nix-build-path-of-building-2.27.2-unstable-2023-04-09.drv-0/source/build
Build type: native build
Project name: POB Frontend
Project version: undefined
C++ compiler for the host machine: clang++ (clang 11.1.0 "clang version 11.1.0")
C++ linker for the host machine: clang++ ld64 609
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: /nix/store/jm59y1h4xx9gax9xjif8cy12jn5w04y6-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
qmake found: YES (/nix/store/svqp8cg96skk0cda5mzkkzmrji8v8dxj-qtbase-6.4.3-dev/bin/qmake) 6.4.3
Run-time dependency qt6 (modules: Core, Gui, OpenGL) found: YES 6.4.3 (qmake)
Run-time dependency luajit found: YES 2.1.0-beta3
Run-time dependency zlib found: YES 1.2.13
Run-time dependency gl found: YES
Detecting Qt6 tools
qmake found: YES (/nix/store/svqp8cg96skk0cda5mzkkzmrji8v8dxj-qtbase-6.4.3-dev/bin/qmake) 6.4.3
Run-time dependency qt6 (modules: Core) found: YES 6.4.3 (qmake)
Program /nix/store/v7b80icccsc9ng1ram1m1sa5xjj6pbpr-qtbase-6.4.3/bin/moc found: NO
Program /nix/store/v7b80icccsc9ng1ram1m1sa5xjj6pbpr-qtbase-6.4.3/libexec/moc found: NO
Program moc6 found: NO
Program moc-qt6 found: NO
Program moc found: NO
Program /nix/store/v7b80icccsc9ng1ram1m1sa5xjj6pbpr-qtbase-6.4.3/bin/uic found: NO
Program /nix/store/v7b80icccsc9ng1ram1m1sa5xjj6pbpr-qtbase-6.4.3/libexec/uic found: NO
Program uic6 found: NO
Program uic-qt6 found: NO
Program uic found: NO
Program /nix/store/v7b80icccsc9ng1ram1m1sa5xjj6pbpr-qtbase-6.4.3/bin/rcc found: NO
Program /nix/store/v7b80icccsc9ng1ram1m1sa5xjj6pbpr-qtbase-6.4.3/libexec/rcc found: NO
Program rcc6 found: NO
Program rcc-qt6 found: NO
Program rcc found: NO
Program /nix/store/v7b80icccsc9ng1ram1m1sa5xjj6pbpr-qtbase-6.4.3/bin/lrelease found: NO
Program /nix/store/v7b80icccsc9ng1ram1m1sa5xjj6pbpr-qtbase-6.4.3/libexec/lrelease found: NO
Program lrelease6 found: NO
Program lrelease-qt6 found: NO
Program lrelease found: YES 6.4.3 (/nix/store/kdr2hv5q666g2qngnxypvg6lv7ggfc9p-qttools-6.4.3-dev/bin/lrelease)
meson.build:23:0: ERROR: MOC sources specified and couldn't find uic-qt6, please check your qt6 installation
A full log can be found at /private/tmp/nix-build-path-of-building-2.27.2-unstable-2023-04-09.drv-0/source/build/meson-logs/meson-log.txt
```
