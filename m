From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 21 Dec 2020 23:02:41 +0000
Message-ID: <100655.c749244813@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-749244813
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a slightly different note, wouldn't you want the libraries for `soldier` to include `RUNPATH ${ORIGIN}`, so that they prefer the co-located curated libraries?

I'm almost able load libraries even from nix:
  Large ldd output
```
$ echo $PWD
/home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu
$ find . -type f -name '*.so*' -exec patchelf --set-rpath '${ORIGIN}' {} \;
$ ldd libSDL2-2.0.so.0.12.0
ldd: warning: you do not have execution permission for `./libSDL2-2.0.so.0.12.0'
	linux-vdso.so.1 (0x00007fff86f21000)
	libasound.so.2 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libasound.so.2 (0x00007f414858e000)
	libm.so.6 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libm.so.6 (0x00007f4148406000)
	libdl.so.2 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libdl.so.2 (0x00007f4148400000)
	libpulse-simple.so.0 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libpulse-simple.so.0 (0x00007f41483f9000)
	libpulse.so.0 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libpulse.so.0 (0x00007f41483a5000)
	libX11.so.6 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libX11.so.6 (0x00007f4148259000)
	libXext.so.6 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libXext.so.6 (0x00007f4148045000)
	libXcursor.so.1 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libXcursor.so.1 (0x00007f4148037000)
	libXinerama.so.1 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libXinerama.so.1 (0x00007f4148031000)
	libXi.so.6 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libXi.so.6 (0x00007f4147e20000)
	libXrandr.so.2 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libXrandr.so.2 (0x00007f4147c12000)
	libXss.so.1 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libXss.so.1 (0x00007f4147c0c000)
	libXxf86vm.so.1 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libXxf86vm.so.1 (0x00007f4147a05000)
	libwayland-egl.so.1 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libwayland-egl.so.1 (0x00007f41479ff000)
	libwayland-client.so.0 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libwayland-client.so.0 (0x00007f41479ed000)
	libwayland-cursor.so.0 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libwayland-cursor.so.0 (0x00007f41479e0000)
	libxkbcommon.so.0 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libxkbcommon.so.0 (0x00007f414799c000)
	libpthread.so.0 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libpthread.so.0 (0x00007f4147974000)
	librt.so.1 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./librt.so.1 (0x00007f4147969000)
	libc.so.6 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libc.so.6 (0x00007f414779c000)
	/nix/store/9l06v7fc38c1x3r2iydl15ksgz0ysb82-glibc-2.32/lib64/ld-linux-x86-64.so.2 (0x00007f4148809000)
	libpulsecommon-12.2.so => not found
	libcap.so.2 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libcap.so.2 (0x00007f4147791000)
	libpulsecommon-12.2.so => not found
	libdbus-1.so.3 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libdbus-1.so.3 (0x00007f4147738000)
	libxcb.so.1 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libxcb.so.1 (0x00007f4147708000)
	libXrender.so.1 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libXrender.so.1 (0x00007f41474fb000)
	libXfixes.so.3 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libXfixes.so.3 (0x00007f41472f4000)
	libffi.so.6 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libffi.so.6 (0x00007f41472e9000)
	libsystemd.so.0 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libsystemd.so.0 (0x00007f4147242000)
	libXau.so.6 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libXau.so.6 (0x00007f414703b000)
	libXdmcp.so.6 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libXdmcp.so.6 (0x00007f4146e34000)
	liblzma.so.5 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./liblzma.so.5 (0x00007f4146e0a000)
	liblz4.so.1 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./liblz4.so.1 (0x00007f4146dea000)
	libgcrypt.so.20 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libgcrypt.so.20 (0x00007f4146cca000)
	libbsd.so.0 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libbsd.so.0 (0x00007f4146cad000)
	libgpg-error.so.0 => /home/jon/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/soldier_0.20201203.0/files/lib/x86_64-linux-gnu/./libgpg-error.so.0 (0x00007f4146c88000)
```
If I flatten the directories, I should be able to load anything.
