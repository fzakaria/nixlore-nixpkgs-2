From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gscan2pdf
Date: Thu, 20 Apr 2023 13:35:06 +0000
Message-ID: <227265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227265
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `gscan2pdf`

### Build log

It runs for a while, and then hangs at
```
t/282_cancel_to_png.t ......................... ok
t/283_to_png_with_error.t ..................... ok
t/291_brightness_contrast.t ................... ok
t/34_Unpaper.t ................................ 1/11 Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
t/34_Unpaper.t ................................ ok
t/351_unpaper.t ............................... 1/7 2023/04/20 13:19:42 [image2 @ 0x4485c0] Encoder did not produce proper pts, making some up.
[image2 @ 0x4485c0] The specified filename '/build/2IAk_txIBm/UECBQw6hxZ.pnm' does not contain an image sequence pattern or a pattern is invalid.
[image2 @ 0x4485c0] Use a pattern such as %03d for an image sequence or use the -update option (with -frames:v 1 if needed) to write a single image.
t/351_unpaper.t ............................... ok
t/352_unpaper.t ............................... 1/3 2023/04/20 13:19:49 [image2 @ 0x4485c0] Encoder did not produce proper pts, making some up.
[image2 @ 0x4485c0] The specified filename '/build/MiytNCqSvD/psm5Deuay9.pnm' does not contain an image sequence pattern or a pattern is invalid.
[image2 @ 0x4485c0] Use a pattern such as %03d for an image sequence or use the -update option (with -frames:v 1 if needed) to write a single image.
t/352_unpaper.t ............................... ok
t/353_cancel_unpaper.t ........................ ok
t/354_unpaper_with_error.t .................... ok
t/355_unpaper2.t .............................. 2023/04/20 13:19:54 [image2 @ 0x4487c0] Encoder did not produce proper pts, making some up.
[image2 @ 0x4487c0] The specified filename '/build/XxHx3VMrFJ/sob6qGEwr5.pnm' does not contain an image sequence pattern or a pattern is invalid.
[image2 @ 0x4487c0] Use a pattern such as %03d for an image sequence or use the -update option (with -frames:v 1 if needed) to write a single image.
[image2 @ 0x44c840] The specified filename '/build/XxHx3VMrFJ/Q8FylKInXH.pnm' does not contain an image sequence pattern or a pattern is invalid.
[image2 @ 0x44c840] Use a pattern such as %03d for an image sequence or use the -update option (with -frames:v 1 if needed) to write a single image.
t/355_unpaper2.t .............................. ok
t/356_unpaper_corrupt_image.t ................. ok
t/357_unpaper_rtl.t ........................... 2023/04/20 13:19:58 [image2 @ 0x4487c0] Encoder did not produce proper pts, making some up.
[image2 @ 0x4487c0] The specified filename '/build/XBqVKeEbN1/BHkGdha9bv.pnm' does not contain an image sequence pattern or a pattern is invalid.
[image2 @ 0x4487c0] Use a pattern such as %03d for an image sequence or use the -update option (with -frames:v 1 if needed) to write a single image.
[image2 @ 0x44c840] The specified filename '/build/XBqVKeEbN1/YQaWQjDh8g.pnm' does not contain an image sequence pattern or a pattern is invalid.
[image2 @ 0x44c840] Use a pattern such as %03d for an image sequence or use the -update option (with -frames:v 1 if needed) to write a single image.
convert: negative or zero image size `/build/XBqVKeEbN1/eWCpZOeDga.pnm' @ error/resize.c/ResizeImage/3743.
*** unhandled exception in callback:
***   "convert" unexpectedly returned exit value 1 at t/357_unpaper_rtl.t line 63.
***  ignoring at /nix/store/vw05hxhfz5ffznwys6n70w2z5hdb8j2p-perl5.36.0-Gtk3-0.038/lib/perl5/site_perl/5.36.0/Gtk3.pm line 572.
```

### Additional context

There was another build failure reported recently at https://github.com/NixOS/nixpkgs/issues/223446 which got fixed at https://github.com/NixOS/nixpkgs/pull/224094.

### Notify maintainers

@pacien @flokli @marsam

### Metadata

```console
~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.8, NixOS, 22.11 (Raccoon), 22.11.20230127.cc4bb87`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `""`
 - channels(jojo): `""`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227265
