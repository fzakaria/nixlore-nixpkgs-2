From: "balacij" <balacij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Wed, 17 May 2023 02:30:07 +0000
Message-ID: <206495.c1550597768@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1550597768
X-GitHub-Login: balacij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: As of Oct 4th, this PR works great for me!

Thank you for the work @zhaofengli :smile: 

By any chance, does anyone have any idea why I can't login to Bambu Studio? The initial login window/getting started window just opens up to a plain black window.

Running from the console (and installing via the `nix shell` mentioned earlier), I'm getting this error followed by an HTTP request dump:
```console

(bambu-studio:81108): Gtk-CRITICAL **: 22:21:40.235: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

** (bambu-studio:81108): CRITICAL **: 22:21:40.245: Cannot register URI scheme wxfs more than once

** (bambu-studio:81108): CRITICAL **: 22:21:40.245: Cannot register URI scheme memory more than once
/nix/store/kw3qkcg847yzrkaw0llnzlmkcih1mpls-gvfs-1.50.4/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_static_name
Failed to load module: /nix/store/kw3qkcg847yzrkaw0llnzlmkcih1mpls-gvfs-1.50.4/lib/gio/modules/libgvfsdbus.so
libEGL warning: MESA-LOADER: failed to open radeonsi: /nix/store/76l4v99sk83ylfwkz8wmwrm4s8h73rhd-glibc-2.35-224/lib/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/98sq0hkrbda37k9iayqdqchkibp8530y-llvm-15.0.7-lib/lib/libLLVM-15.so) (search paths /run/opengl-driver/lib/dri, suffix _dri)

libEGL warning: MESA-LOADER: failed to open swrast: /nix/store/76l4v99sk83ylfwkz8wmwrm4s8h73rhd-glibc-2.35-224/lib/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/98sq0hkrbda37k9iayqdqchkibp8530y-llvm-15.0.7-lib/lib/libLLVM-15.so) (search paths /run/opengl-driver/lib/dri, suffix _dri)

EGLDisplay Initialization failed: EGL_NOT_INITIALIZED
Cannot create EGL context: invalid display (last error: EGL_SUCCESS)
*   Trying 54.153.50.31:443...
* Connected to e.bambulab.com (54.153.50.31) port 443 (#0)
* ALPN: offers h2,http/1.1
* SSL connection using TLSv1.3 / TLS_AES_128_GCM_SHA256
* ALPN: server accepted h2
* Server certificate:
*  subject: CN=*.bambulab.com
*  start date: Jun 30 00:00:00 2022 GMT
*  expire date: Jul 15 23:59:59 2023 GMT
*  issuer: C=US; O=DigiCert, Inc.; CN=RapidSSL Global TLS RSA4096 SHA256 2022 CA1
*  SSL certificate verify result: unable to get local issuer certificate (20), continuing anyway.
* using HTTP/2
...
```
