From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helm: fails to start with MESA errors
Date: Thu, 20 Aug 2020 07:08:12 +0000
Message-ID: <95806.c677387382@nixpkgs.nixlore.dev>
In-Reply-To: <95806@nixpkgs.nixlore.dev>
References: <95806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95806#issuecomment-677387382
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See [#94315 (comment)](https://github.com/NixOS/nixpkgs/issues/94315#issuecomment-673402072) (and following comments) ;)

Good additional input, thanks.

> If you enable the verbose output ([#94315 (comment)](https://github.com/NixOS/nixpkgs/issues/94315#issuecomment-667942575)) you'll likely get something similar.

```
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/aengelen/.drirc: No such file or directory.
libGL: using driver i915 for 14
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/aengelen/.drirc: No such file or directory.
libGL: using driver i915 for 14
libGL: pci id for fd 14: 8086:3e9b, driver iris
libGL: MESA-LOADER: failed to open /run/opengl-driver/lib/dri/iris_dri.so: /nix/store/gp8q4g5q5gd9rn75ghmzgykgx3wx82lz-gcc-8.4.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.26' not found (required by /nix/store/h9k66011q5lakgl67prkknxrbx33rr38-llvm-9.0.1-lib/lib/libLLVM-9.so)
libGL error: MESA-LOADER: failed to open iris (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: iris
libGL: using driver i915 for 14
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/aengelen/.drirc: No such file or directory.
libGL: using driver i915 for 14
libGL: pci id for fd 14: 8086:3e9b, driver iris
libGL: MESA-LOADER: failed to open /run/opengl-driver/lib/dri/iris_dri.so: /nix/store/gp8q4g5q5gd9rn75ghmzgykgx3wx82lz-gcc-8.4.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.26' not found (required by /nix/store/h9k66011q5lakgl67prkknxrbx33rr38-llvm-9.0.1-lib/lib/libLLVM-9.so)
libGL error: MESA-LOADER: failed to open iris (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: iris
libGL: MESA-LOADER: failed to open /run/opengl-driver/lib/dri/swrast_dri.so: /nix/store/gp8q4g5q5gd9rn75ghmzgykgx3wx82lz-gcc-8.4.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.26' not found (required by /nix/store/h9k66011q5lakgl67prkknxrbx33rr38-llvm-9.0.1-lib/lib/libLLVM-9.so)
libGL error: MESA-LOADER: failed to open swrast (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: swrast
```

So mainly

```
libGL: MESA-LOADER: failed to open /run/opengl-driver/lib/dri/iris_dri.so: /nix/store/gp8q4g5q5gd9rn75ghmzgykgx3wx82lz-gcc-8.4.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.26' not found (required by /nix/store/h9k66011q5lakgl67prkknxrbx33rr38-llvm-9.0.1-lib/lib/libLLVM-9.so)
```

> Also: Feel free to open a new issue if you find the source of this impurity (though this might be too time to find). Unfortunately we're getting a lot of those glibc impurities lately... :o

Right - I don't *think* there's different nixpkgs revisions in play side-by-side here, but I'll try and double-check.
