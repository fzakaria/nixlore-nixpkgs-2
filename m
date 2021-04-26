From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy340 not working: using the wrong libGL.so file
Date: Mon, 26 Apr 2021 12:13:55 +0000
Message-ID: <120602.c826786570@nixpkgs.nixlore.dev>
In-Reply-To: <120602@nixpkgs.nixlore.dev>
References: <120602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120602#issuecomment-826786570
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: on current nixos-unstable I get this for glxgears
```
 ldd `which glxgears`|grep -i libgl 
	libGL.so.1 => /nix/store/v3xi47p44wfdgc06hw9i90nqdja7d2xn-libGL-1.3.2/lib/libGL.so.1 (0x00007f26c37ce000)
	libGLX.so.0 => /nix/store/w4ydr5lczfnqkz1dg3ga0gakiddzbqh7-libglvnd-1.3.2/lib/libGLX.so.0 (0x00007f26c334e000)
	libGLdispatch.so.0 => /nix/store/w4ydr5lczfnqkz1dg3ga0gakiddzbqh7-libglvnd-1.3.2/lib/libGLdispatch.so.0 (0x00007f26c3280000)
```

starting glxgears with strace
```
strace glxgears 2>&1|egrep -i 'libgl|nvidia|icd|opengl'|grep -v 'ENOENT'
openat(AT_FDCWD, "/nix/store/v3xi47p44wfdgc06hw9i90nqdja7d2xn-libGL-1.3.2/lib/libGL.so.1", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/nix/store/w4ydr5lczfnqkz1dg3ga0gakiddzbqh7-libglvnd-1.3.2/lib/libGLX.so.0", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/nix/store/w4ydr5lczfnqkz1dg3ga0gakiddzbqh7-libglvnd-1.3.2/lib/libGLdispatch.so.0", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/run/opengl-driver/lib/libGLX_nvidia.so.0", O_RDONLY|O_CLOEXEC) = 4
openat(AT_FDCWD, "/nix/store/05h8rrxpxmsg84pg7mnm1bw4w4b54fp3-nvidia-x11-460.73.01-5.11.14/lib/libnvidia-tls.so.460.73.01", O_RDONLY|O_CLOEXEC) = 4
openat(AT_FDCWD, "/nix/store/05h8rrxpxmsg84pg7mnm1bw4w4b54fp3-nvidia-x11-460.73.01-5.11.14/lib/libnvidia-glcore.so.460.73.01", O_RDONLY|O_CLOEXEC) = 4
openat(AT_FDCWD, "/etc/nvidia/nvidia-application-profiles-rc", O_RDONLY) = 4
openat(AT_FDCWD, "/nix/store/w4ydr5lczfnqkz1dg3ga0gakiddzbqh7-libglvnd-1.3.2/lib/libGL.so.1.7.0", O_RDONLY) = 4
openat(AT_FDCWD, "/nix/store/w4ydr5lczfnqkz1dg3ga0gakiddzbqh7-libglvnd-1.3.2/lib/libGLX.so.0.0.0", O_RDONLY) = 4
openat(AT_FDCWD, "/nix/store/w4ydr5lczfnqkz1dg3ga0gakiddzbqh7-libglvnd-1.3.2/lib/libGLdispatch.so.0.0.0", O_RDONLY) = 4
openat(AT_FDCWD, "/nix/store/05h8rrxpxmsg84pg7mnm1bw4w4b54fp3-nvidia-x11-460.73.01-5.11.14/lib/libGLX_nvidia.so.460.73.01", O_RDONLY) = 4
openat(AT_FDCWD, "/nix/store/05h8rrxpxmsg84pg7mnm1bw4w4b54fp3-nvidia-x11-460.73.01-5.11.14/lib/libnvidia-tls.so.460.73.01", O_RDONLY) = 4
openat(AT_FDCWD, "/nix/store/05h8rrxpxmsg84pg7mnm1bw4w4b54fp3-nvidia-x11-460.73.01-5.11.14/lib/libnvidia-glcore.so.460.73.01", O_RDONLY) = 4
openat(AT_FDCWD, "/nix/store/05h8rrxpxmsg84pg7mnm1bw4w4b54fp3-nvidia-x11-460.73.01-5.11.14/lib/libGLX_nvidia.so.460.73.01", O_RDONLY) = 4
openat(AT_FDCWD, "/nix/store/05h8rrxpxmsg84pg7mnm1bw4w4b54fp3-nvidia-x11-460.73.01-5.11.14/lib/libGLX_nvidia.so.460.73.01", O_RDONLY) = 5
openat(AT_FDCWD, "/nix/store/05h8rrxpxmsg84pg7mnm1bw4w4b54fp3-nvidia-x11-460.73.01-5.11.14/lib/libnvidia-glcore.so.460.73.01", O_RDONLY) = 4
openat(AT_FDCWD, "/nix/store/05h8rrxpxmsg84pg7mnm1bw4w4b54fp3-nvidia-x11-460.73.01-5.11.14/lib/libnvidia-glcore.so.460.73.01", O_RDONLY) = 5
connect(4, {sa_family=AF_UNIX, sun_path=@"var/run/nvidia-xdriver-2f9b7124\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"}, 66) = 0
connect(5, {sa_family=AF_UNIX, sun_path=@"var/run/nvidia-xdriver-2f9b7124\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"}, 66) = 0
openat(AT_FDCWD, "/nix/store/w4ydr5lczfnqkz1dg3ga0gakiddzbqh7-libglvnd-1.3.2/lib/libGL.so.1.7.0", O_RDONLY) = 6
openat(AT_FDCWD, "/nix/store/w4ydr5lczfnqkz1dg3ga0gakiddzbqh7-libglvnd-1.3.2/lib/libGLX.so.0.0.0", O_RDONLY) = 6
openat(AT_FDCWD, "/nix/store/w4ydr5lczfnqkz1dg3ga0gakiddzbqh7-libglvnd-1.3.2/lib/libGLdispatch.so.0.0.0", O_RDONLY) = 6
openat(AT_FDCWD, "/nix/store/05h8rrxpxmsg84pg7mnm1bw4w4b54fp3-nvidia-x11-460.73.01-5.11.14/lib/libGLX_nvidia.so.460.73.01", O_RDONLY) = 6
openat(AT_FDCWD, "/nix/store/05h8rrxpxmsg84pg7mnm1bw4w4b54fp3-nvidia-x11-460.73.01-5.11.14/lib/libnvidia-tls.so.460.73.01", O_RDONLY) = 6
openat(AT_FDCWD, "/nix/store/05h8rrxpxmsg84pg7mnm1bw4w4b54fp3-nvidia-x11-460.73.01-5.11.14/lib/libnvidia-glcore.so.460.73.01", O_RDONLY) = 6
openat(AT_FDCWD, "/proc/driver/nvidia/params", O_RDONLY) = 6
stat("/dev/nvidiactl", {st_mode=S_IFCHR|0666, st_rdev=makedev(0xc3, 0xff), ...}) = 0
openat(AT_FDCWD, "/dev/nvidiactl", O_RDWR) = 6
openat(AT_FDCWD, "/proc/driver/nvidia/params", O_RDONLY) = 7
stat("/dev/nvidia-modeset", {st_mode=S_IFCHR|0666, st_rdev=makedev(0xc3, 0xfe), ...}) = 0
openat(AT_FDCWD, "/dev/nvidia-modeset", O_RDWR|O_CLOEXEC) = 7
openat(AT_FDCWD, "/proc/driver/nvidia/params", O_RDONLY) = 8
stat("/dev/nvidia0", {st_mode=S_IFCHR|0666, st_rdev=makedev(0xc3, 0), ...}) = 0
openat(AT_FDCWD, "/dev/nvidia0", O_RDWR|O_CLOEXEC) = 8
openat(AT_FDCWD, "/proc/driver/nvidia/params", O_RDONLY) = 9
stat("/dev/nvidia0", {st_mode=S_IFCHR|0666, st_rdev=makedev(0xc3, 0), ...}) = 0
openat(AT_FDCWD, "/dev/nvidia0", O_RDWR|O_CLOEXEC) = 9
openat(AT_FDCWD, "/dev/nvidia0", O_RDWR|O_CLOEXEC) = 10
```

I don't know how it goes directly from
```
openat(AT_FDCWD, "/nix/store/w4ydr5lczfnqkz1dg3ga0gakiddzbqh7-libglvnd-1.3.2/lib/libGLdispatch.so.0", O_RDONLY|O_CLOEXEC) = 3
```
to
```
openat(AT_FDCWD, "/run/opengl-driver/lib/libGLX_nvidia.so.0", O_RDONLY|O_CLOEXEC) = 4
```


I think using `LD_LIBRARY_PATH` to select the driver was dropped in favor of [libglvnd](https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/development/libraries/libglvnd/default.nix)

Might also be relevant https://github.com/NixOS/nixpkgs/blob/d600f006643e074c2ef1d72e462e218b647a096c/pkgs/build-support/add-opengl-runpath/setup-hook.sh

It looks like the legacy driver does not contain any libGLX.so file, or it might be not copied due to the installation script.

Unfortunately I can not test, as my card is not supported by the legacy driver.
