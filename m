From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium via ozone/wayland can not play videos
Date: Wed, 25 Nov 2020 10:58:12 +0000
Message-ID: <104885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104885
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Chromium on ozone/wayland can not play videos. Has errors in the log

**To Reproduce**
Steps to reproduce the behavior:
1. be on `unstable` with sway
2. start via `$ chromium -enable-features=UseOzonePlatform -ozone-platform=wayland`
3. try to open https://www.youtube.com/watch?v=hVvEISFw9w0

**Expected behavior**
Video should play

**Observed behavior**
Video does not play. Errors in the log which correlate to trying to watch videos

**Additional context**
console log:
```
~ $ chromium -enable-features=UseOzonePlatform -ozone-platform=wayland
[8990:8990:1125/115341.050188:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
[8957:9022:1125/115341.079959:ERROR:object_proxy.cc(621)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[8957:9022:1125/115341.084162:ERROR:object_proxy.cc(621)] Failed to call method: org.freedesktop.UPower.GetDisplayDevice: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[8957:9022:1125/115341.085450:ERROR:object_proxy.cc(621)] Failed to call method: org.freedesktop.UPower.EnumerateDevices: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
WARNING: Kernel has no file descriptor comparison support: Function not implemented
[8990:8990:1125/115341.173663:ERROR:shared_context_state.cc(74)] Skia shader compilation error
------------------------

Errors:

[8990:8990:1125/115341.182664:ERROR:shared_context_state.cc(74)] Skia shader compilation error
------------------------

Errors:

[8990:8990:1125/115341.875115:ERROR:shared_context_state.cc(74)] Skia shader compilation error
------------------------

Errors:

[8990:8990:1125/115341.877472:ERROR:shared_context_state.cc(74)] Skia shader compilation error
------------------------

Errors:

[8990:8990:1125/115341.881079:ERROR:shared_context_state.cc(74)] Skia shader compilation error
------------------------

Errors:

[8990:8990:1125/115341.902295:ERROR:shared_context_state.cc(74)] Skia shader compilation error
------------------------

Errors:

[8990:8990:1125/115341.946859:ERROR:shared_context_state.cc(74)] Skia shader compilation error
------------------------

Errors:

[8990:8990:1125/115342.459109:ERROR:shared_context_state.cc(74)] Skia shader compilation error
------------------------

Errors:

[9017:13:1125/115347.527278:ERROR:client_native_pixmap_dmabuf.cc(252)] Failed to mmap dmabuf: Permission denied (13)
[8990:8990:1125/115347.534829:ERROR:shared_context_state.cc(74)] Skia shader compilation error
------------------------

Errors:

[8990:8990:1125/115347.673750:ERROR:shared_context_state.cc(74)] Skia shader compilation error
------------------------

Errors:

[8990:8990:1125/115347.680073:ERROR:shared_context_state.cc(74)] Skia shader compilation error
------------------------

Errors:

[9017:13:1125/115352.144819:ERROR:client_native_pixmap_dmabuf.cc(252)] Failed to mmap dmabuf: Permission denied (13)
```

**Notify maintainers**
@primeos 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.9, NixOS, 21.03pre253635.2247d824fe0 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(mh): `""`
 - channels(root): `"nixos-21.03pre253635.2247d824fe0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

~ $ chromium --version
Chromium 87.0.4280.66
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104885
