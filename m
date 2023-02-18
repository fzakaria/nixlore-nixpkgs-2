From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch
Date: Sat, 18 Feb 2023 20:54:49 +0000
Message-ID: <191847.c1435767154@nixpkgs.nixlore.dev>
In-Reply-To: <191847@nixpkgs.nixlore.dev>
References: <191847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191847#issuecomment-1435767154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> libGL error: MESA-LOADER: failed to open radeonsi: /lib32/libc.so.6: version `GLIBC_2.34' not found (required by /run/opengl-driver-32/lib/dri/radeonsi_dri.so) (search paths /run/opengl-driver-32/lib/dri, suffix _dri)
> libGL error: failed to load driver: radeonsi
> libGL error: MESA-LOADER: failed to open radeonsi: /lib32/libc.so.6: version `GLIBC_2.34' not found (required by /run/opengl-driver-32/lib/dri/radeonsi_dri.so) (search paths /run/opengl-driver-32/lib/dri, suffix _dri)
> libGL error: failed to load driver: radeonsi
> libGL error: MESA-LOADER: failed to open swrast: /lib32/libc.so.6: version `GLIBC_2.34' not found (required by /run/opengl-driver-32/lib/dri/swrast_dri.so) (search paths /run/opengl-driver-32/lib/dri, suffix _dri)
> libGL error: failed to load driver: swrast
> ```

This hints at a glibc version mismatch which is usually caused by one of the following reasons:
- nixos-rebuild updated glibc -> reboot to fix this
- LD_LIBRARY_PATH draws in older glibc versions -> unset
- you are on a distro using an older glibs, see previous point, otherwise impurities need to debugged.


As this works on nixos-unstale I am closing this.
