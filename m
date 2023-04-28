From: "gelerum" <gelerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Timeshift can't find the .../script.sh to create a snapshot
Date: Fri, 28 Apr 2023 12:28:57 +0000
Message-ID: <228728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228728
X-GitHub-Login: gelerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I can't create a snapshot with timeshift v22.06.5 (both cli util and gui), because it can't find the script `E: AsyncTask.begin()
E: Failed to execute child process “/root/.temp/zl3YQZyf/2023-04-28_19-17-26/script.sh” (No such file or directory)
^C0,00% complete (??? remaining)`

```
(timeshift-gtk:2426): dbind-WARNING **: 19:02:13.384: AT-SPI: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
App config loaded: /etc/timeshift/timeshift.json
Mounted '/dev/dm-0 (nvme0n1p6)' at '/run/timeshift/2426/backup'
gelerum@pc:~/ > timeshift-launcher 

(timeshift-gtk:3487): dbind-WARNING **: 19:13:48.346: AT-SPI: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
[Warning] Deleted invalid lock
App config loaded: /etc/timeshift/timeshift.json
Mounted '/dev/dm-0 (nvme0n1p6)' at '/run/timeshift/3487/backup'

(timeshift-gtk:3487): Gtk-WARNING **: 19:13:48.468: Found an icon but could not load it. Most likely gdk-pixbuf does not provide SVG support.

E: Failed to execute child process “/root/.temp/i0PPJTC6/16826840322234039557.sh” (No such file or directory)
E: Failed to estimate system size

** (timeshift-gtk:3487): CRITICAL **: 19:13:52.348: tee_jee_logging_log_error: assertion 'message != NULL' failed

** (timeshift-gtk:3487): CRITICAL **: 19:13:52.348: tee_jee_logging_log_error: assertion 'message != NULL' failed
App config saved: /etc/timeshift/timeshift.json


------------------------------------------------------------------------------
Estimating system size...
E: Failed to execute child process “/root/.temp/i0PPJTC6/16826840321777694812.sh” (No such file or directory)
E: Failed to estimate system size

** (timeshift-gtk:3487): CRITICAL **: 19:13:52.597: tee_jee_logging_log_error: assertion 'message != NULL' failed

** (timeshift-gtk:3487): CRITICAL **: 19:13:52.597: tee_jee_logging_log_error: assertion 'message != NULL' failed
App config saved: /etc/timeshift/timeshift.json
Creating new snapshot...(RSYNC)
Saving to device: /dev/dm-0, mounted at path: /run/timeshift/3487/backup
Syncing files with rsync...
E: AsyncTask.begin()
E: Failed to execute child process “/root/.temp/i0PPJTC6/2023-04-28_19-13-52/script.sh” (No such file or directory)
^C0,00% complete (??? remaining)
```

### Steps To Reproduce
1. install timeshift package via home-manager or environment.systemPackages
2. Enable rsync option
3. Try to create a snapshot via GUI or `timeshift --create`

### Additional context
I tried timeshift installed via home-manager and via configuration.nix. The same result. 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.108, NixOS, 22.11 (Raccoon), 22.11.3935.60c0f762658`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(gelerum): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228728
