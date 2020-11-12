From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iortcw and openjk don't work from Steam client
Date: Thu, 12 Nov 2020 17:42:31 +0000
Message-ID: <103629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103629
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`iortcw` and `openjk` engine throw errors when launched from Steam client
```
"Failed loading /nix/store/j5ryksisijvk09mxsw8858dzkhp3vhm6-iortcw/opt/iortcw/renderer_sp_opengl1_x86_64.so: /steamrt/amd64/usr/lib/x86_64-linux-gnu/libjpeg.so.62: version `LIBJPEGTURBO_6.2' not found (required by /nix/store/j5ryksisijv"
Failed to load renderer
```
```
Sys_LoadDll(/nix/store/dy73dr917bdmw2s0q5vxm1ksdgv5jix1-OpenJK-2020-07-03/opt/JediAcademy/rdsp-vanilla_x86_64.so) failed: "Failed loading /nix/store/dy73dr917bdmw2s0q5vxm1ksdgv5jix1-OpenJK-2020-07-03/opt/JediAcademy/rdsp-vanilla_x86_64.so: /steamrt/amd64/usr/lib/x86_64-linux-gnu/libjpeg.so.62: version `LIBJPEGTURBO_6.2' not found (required by /nix/store/dy73dr917bd"
```
If I change `libjpeg_turbo` dependency to `libjpeg_original` in derivations, both work from Steam client
But why? `openxray` uses `libjpeg_turbo` too but it works fine from Steam without need to use `libjpeg_original`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103629
