From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-studio crashes trying to start the color selector
Date: Fri, 12 Nov 2021 17:54:30 +0000
Message-ID: <145661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145661
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`obs-studio` from the current `nixos-unstable` crashes when you use a function that starts up a gtk color chooser. The error message I see in syslog is:

~~~
.obs-wrapped[24019]: Settings schema 'org.gtk.Settings.ColorChooser' is not installed
kernel: traps: .obs-wrapped[24019] trap int3 ip:7f077b7d09f7 sp:7ffd8c425e80 error:0 in libglib-2.0.so.0.7000.0[7f077b793000+8b000]
systemd[1]: Started Process Core Dump (PID 24041/UID 0).
systemd-coredump[24042]: [🡕] Process 24019 (.obs-wrapped) of user 1000 dumped core.
~~~

I suppose this means that OBS needs `wrapGAppsHook` in `nativeBuildInputs`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145661
