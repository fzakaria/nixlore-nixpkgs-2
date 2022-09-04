From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad cannot use nvcodec by default
Date: Sun, 04 Sep 2022 03:27:36 +0000
Message-ID: <189217.c1236243710@nixpkgs.nixlore.dev>
In-Reply-To: <189217@nixpkgs.nixlore.dev>
References: <189217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189217#issuecomment-1236243710
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I add this to `pkgs/development/libraries/gstreamer/bad/default.nix`:
```
postFixup = ''
  addOpenGLRunpath $(find $out -type f)
'';
```
and add this to `pkgs/development/libraries/gstreamer/core/default.nix`:
```
postFixup = ''
  addOpenGLRunpath $(find $out -type f)
  addOpenGLRunpath $(find $bin -type f)
'';
```

After building the system, I run this:
```bash
export GST_PLUGIN_SYSTEM_PATH_1_0=/nix/store/hash-gst-plugins-bad-1.20.1/lib
LD_DEBUG=libs GST_DEBUG=2 /nix/store/hash-gstreamer-1.20.1-bin/bin/gst-inspect-1.0 nvcodec
```

Here is the full log: [log.txt](https://github.com/NixOS/nixpkgs/files/9483774/log.txt)

The relevant part is:
```console
      9800:     find library=libcuda.so.1 [0]; searching
      9800:      search path=/nix/store/hwfw0q5plnqv7qqyz41i9jj9df5p556c-glib-2.72.3/lib                (RUNPATH from file /nix/store/gpg5pbkapbwl5s1210h1b77408ii6a3s-gstreamer-1.20.1/libexec/gstreamer-1.0/gst-plugin-scanner)
      9800:       trying file=/nix/store/hwfw0q5plnqv7qqyz41i9jj9df5p556c-glib-2.72.3/lib/libcuda.so.1
      9800:      search path=/nix/store/6f66prpgx1qx4n6k450sxs3d157ia1ps-glibc-2.35-163/lib             (system search path)
      9800:       trying file=/nix/store/6f66prpgx1qx4n6k450sxs3d157ia1ps-glibc-2.35-163/lib/libcuda.so.1
      9800:      search cache=/nix/store/6f66prpgx1qx4n6k450sxs3d157ia1ps-glibc-2.35-163/etc/ld.so.cache
      9800:      search path=/nix/store/6f66prpgx1qx4n6k450sxs3d157ia1ps-glibc-2.35-163/lib             (system search path)
      9800:       trying file=/nix/store/6f66prpgx1qx4n6k450sxs3d157ia1ps-glibc-2.35-163/lib/libcuda.so.1
      9800:     
0:00:00.042290579  9800       0xba9ea0 WARN                 nvcodec gstcudaloader.c:139:gst_cuda_load_library: Could not open library libcuda.so.1, libcuda.so.1: cannot open shared object file: No such file or directory
0:00:00.042295551  9800       0xba9ea0 WARN                 nvcodec plugin.c:73:plugin_init: Failed to load cuda library
```

However, before and after this part, the runpath of `/nix/store/gpg5pbkapbwl5s1210h1b77408ii6a3s-gstreamer-1.20.1/libexec/gstreamer-1.0/gst-plugin-scanner` does have `/run/opengl-driver/lib`.
