From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dota 2 no longer works on NixOS after nemestice update
Date: Thu, 24 Jun 2021 19:24:36 +0000
Message-ID: <128021.c867894543@nixpkgs.nixlore.dev>
In-Reply-To: <128021@nixpkgs.nixlore.dev>
References: <128021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128021#issuecomment-867894543
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a valve issue. They didn't distribute a library which they added as an absolute NEEDED library:

```
 failed to dlopen "/home/jon/.local/share/Steam/steamapps/common/dota 2 beta/game/bin/linuxsteamrt64/libcairo.so" error=/home/jon/.local/share/Steam/steamapps/common/dota 2 beta/game/bin/linuxsteamrt64/libcairo.so: cannot open shared object file: No such file or directory
 ```
```
$ ls /home/jon/.local/share/Steam/steamapps/common/dota\ 2\ beta/game/bin/linuxsteamrt64/
cairo.so                libicuuc.so            libpanorama_text_pango.so  libsoundsystem.so             libvgui2.so
dota2                   libinputsystem.so      libparticles.so            libsteam_api.so               libvguirendersurface.so
fltlnx64.flt            liblocalize.so         libphonon.so               libsteamaudio.so              libvideo.so
libanimationsystem.so   libmaterialsystem2.so  librendersystemempty.so    libsteamnetworkingsockets.so  libvphysics2.so
libavcodec.so.57        libmeshsystem.so       librendersystemgl.so       libswscale.so.4               libvr.so
libavformat.so.57       libmpg123.so.0         librendersystemvulkan.so   libtcmalloc_minimal.so.0      libvscript.so
libavresample.so.3      libnetworksystem.so    libresourcesystem.so       libtier0.so                   libworldrenderer.so
libavutil.so.55         libopenvr_api.so       libscenefilecache.so       libv8.so                      steam_appid.txt
libengine2.so           libpango-1.0.so        libscenesystem.so          libv8_libbase.so              WINDOWSTEMPDIR_FONTCONFIG_CACHE
libfilesystem_stdio.so  libpangoft2-1.0.so     libschemasystem.so         libv8_libplatform.so
libicui18n.so           libpanorama.so         libSDL2-2.0.so.0           libvconcomm.so
```
