From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia drivers with linuxPackages_latest
Date: Thu, 20 Apr 2023 16:03:07 +0000
Message-ID: <221035.c1516587835@nixpkgs.nixlore.dev>
In-Reply-To: <221035@nixpkgs.nixlore.dev>
References: <221035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221035#issuecomment-1516587835
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appear to be facing a similar issue, this time when building modules for kernel 6.2.11.

The error message is however not entirely the same.

```bash
error: builder for '/nix/store/j7w46d05lnn01dizcrafrrkjkq4d955f-nvidia-x11-520.56.06-6.2.11.drv' failed with exit code 2;
       last 10 log lines:
       >    97 |     bool primary_event = false;
       >       |          ^~~~~~~~~~~~~
       > /build/NVIDIA-Linux-x86_64-520.56.06/kernel/nvidia-drm/nvidia-drm-modeset.c:96:23: warning: unused variable 'primary_plane' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-variable-Wunused-variable8;;]
       >    96 |     struct drm_plane *primary_plane = crtc->primary;
       >       |                       ^~~~~~~~~~~~~
       > make[2]: *** [/nix/store/vzcadfyrbcd24pwp29qn3ry5czsh00r4-linux-6.2.11-dev/lib/modules/6.2.11/source/Makefile:2021: /build/NVIDIA-Linux-x86_64-520.56.06/kernel] Error 2
       > make[2]: Leaving directory '/nix/store/vzcadfyrbcd24pwp29qn3ry5czsh00r4-linux-6.2.11-dev/lib/modules/6.2.11/build'
       > make[1]: *** [Makefile:242: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/vzcadfyrbcd24pwp29qn3ry5czsh00r4-linux-6.2.11-dev/lib/modules/6.2.11/source'
       > make: *** [Makefile:82: modules] Error 2
       For full logs, run 'nix log /nix/store/j7w46d05lnn01dizcrafrrkjkq4d955f-nvidia-x11-520.56.06-6.2.11.drv'.
```
