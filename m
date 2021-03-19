From: "klautcomputing" <klautcomputing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio-modules-bt breaks pulseaudio
Date: Fri, 19 Mar 2021 20:59:32 +0000
Message-ID: <116956.c803128465@nixpkgs.nixlore.dev>
In-Reply-To: <116956@nixpkgs.nixlore.dev>
References: <116956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116956#issuecomment-803128465
X-GitHub-Login: klautcomputing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I run the 13.0 version from my terminal, it seems I am get the same errors as systemd did as shown in the journal log:
```/nix/store/spchay1hsf4zwsxg3246s747080g3lry-pulseaudio-13.0/bin/pulseaudio
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-device-restore.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-device-restore".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-stream-restore.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-stream-restore".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-card-restore.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-card-restore".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-augment-properties.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-augment-properties".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-switch-on-port-available.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-switch-on-port-available".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-udev-detect.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-udev-detect".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-jackdbus-detect.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-jackdbus-detect".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/pcwrrwh1bmclpcrcgbbxhy0pp4aqhvw1-pulseaudio-modules-bt-1.4/lib/pulse-14.2/modules/module-bluetooth-policy.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-bluetooth-policy".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/pcwrrwh1bmclpcrcgbbxhy0pp4aqhvw1-pulseaudio-modules-bt-1.4/lib/pulse-14.2/modules/module-bluetooth-discover.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-bluetooth-discover".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-esound-protocol-unix.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-esound-protocol-unix".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-native-protocol-unix.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-native-protocol-unix".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-gsettings.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-gsettings".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-default-device-restore.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-default-device-restore".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-always-sink.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-always-sink".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-intended-roles.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-intended-roles".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-suspend-on-idle.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-suspend-on-idle".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-console-kit.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-console-kit".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-systemd-login.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-systemd-login".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-position-event-sounds.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-position-event-sounds".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-role-cork.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-role-cork".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-filter-heuristics.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-filter-heuristics".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-filter-apply.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-filter-apply".
E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulse-14.2/modules/module-switch-on-connect.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/lib/pulseaudio/libpulsecommon-14.2.so)
E: [pulseaudio] module.c: Failed to open module "module-switch-on-connect".
E: [pulseaudio] main.c: Daemon startup without any loaded modules, refusing to work.```
