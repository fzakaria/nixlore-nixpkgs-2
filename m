From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't open file chooser in chromium with --gtk-version=4
Date: Fri, 28 Apr 2023 18:49:01 +0000
Message-ID: <228770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228770
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When launching chromium with `--gtk-version=4`, opening file chooser anywhere will make chromium freeze and exit. Terminal outputs:
```
(process:1791490): GLib-GIO-ERROR **: 02:30:19.894: Settings schema 'org.gtk.gtk4.Settings.FileChooser' is not installed
[0429/023019.900230:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0429/023019.900388:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0429/023019.900959:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0429/023019.900977:ERROR:process_memory_range.cc(75)] read out of range
Trace/breakpoint trap (core dumped)
```
However, since [`--enable-wayland-ime` is still not ready](https://bugs.chromium.org/p/chromium/issues/detail?id=1431532), `--gtk-version=4` is an important workaround for IME users.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch chromium with `--gtk-version=4`
2. Open file chooser in any webpages
3. Chromium crashes.

### Expected behavior
Chromium launches with no problems.

### Additional context
Even if not using chromium with `--gtk-version=4`, the file chooser doesn't apply custom icon themes. This indicates maybe we should consider using `wrapGAppsHook` or similar approach.

### Notify maintainers

@primeos @thefloweringash

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228770
