From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.20.0 -> 1.21.0
Date: Wed, 06 Jul 2022 21:15:47 +0000
Message-ID: <180168.c1176756577@nixpkgs.nixlore.dev>
In-Reply-To: <180168@nixpkgs.nixlore.dev>
References: <180168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180168#issuecomment-1176756577
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews :)

I was a bit surprised about all of the build warnings - I don't remember them from previous PRs but I get the same warnings with 1.20.0 so it should be "fine" (no new regressions). Examples:
```
[14/107] Generating doc/doxygen/xml/wayland-architecture.png with a custom command
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
[...]
Writing apa.html for appendix(appe-Wayland-Protocol)
Error: no ID for constraint linkend: "Client-structwl__interface_1a3ee0780631cad42bcc90a8deb76caec8".
Error: no ID for constraint linkend: "Client-structwl__interface_1ac7b9bc6c0352b4100213109094ca55fa".
[...]
[20/107] Generating doc/doxygen/man-pages-3 with a custom command
/build/wayland-1.20.0/cursor/wayland-cursor.c:504: warning: argument 'cursor' of command @param is not found in the argument list of wl_cursor_frame(struct wl_cursor *_cursor, uint32_t time)
[...]
 [28/107] Generating doc/publican/sources/Architecture.xml with a custom command
warning: failed to load external entity "../doc/publican/images/x-architecture.map"
warning: failed to load external entity "../doc/publican/images/wayland-architecture.map"
```

They all seem to affect just the documentation. I'll try to take a closer look at this later (feel free to help out if you're interested). We can probably only do something about the Fontconfig error (and "failed to load external entity" - I haven't looked a the code yet but I guess those files should already exist).

My other checks were fine. I also run the following tests:
```console
$ nix-build -A pkgsCross.aarch64-multiplatform.wayland
/nix/store/k4j0irzfkd3f2d12kyfv0ijb7vkr09va-wayland-aarch64-unknown-linux-gnu-1.21.0
$ nix-build -A nixosTests.tinywl
/nix/store/w5dm8lxhkhvgwqrfcxyk37i41nc85d1r-vm-test-run-tinywl
# Sway but without the Pinentry part for now to avoid Qt rebuilds:
$ nix-build -A nixosTests.sway
/nix/store/gq6bax38wf867w7f7znz7l3scpd0rm8s-vm-test-run-sway
```

So this should be good to go :)

Edit: And not sure if renaming the patch was worth it but I guess it doesn't matter much anyway as diffs of diffs aren't that readable anyway.
