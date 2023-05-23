From: "chronicc" <chronicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode crashes when moving a file via drag & drop
Date: Tue, 23 May 2023 09:21:17 +0000
Message-ID: <233576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233576
X-GitHub-Login: chronicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to move a file into another folder via drag&drop, the editor crashes. Sometimes it also crashes when opening/closing a file/folder.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open vscode
2. Try to move a file into another folder via drag&drop
4. Crash

### Expected behavior
vscode does not crash

### Additional context

I tested this on branch `nixpkgs-unstable` and `nixos-23.05`.

Verbose terminal output:
```shell
[32581:0523/111545.105602:ERROR:wayland_event_watcher.cc(36)] libwayland: wl_surface@61: error 2: Buffer size (163x49) is not divisible by scale (2)
[0523/111545.112784:ERROR:process_memory_range.cc(75)] read out of range
[0523/111545.119446:ERROR:directory_reader_posix.cc(42)] opendir /home/chronicc/.config/Code/Crashpad/attachments/65e28708-0692-4204-a3f9-0e28069a4101: No such file or directory (2)
[0523/111545.123460:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl.so: cannot open shared object file: No such file or directory
[0523/111545.123484:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl-gnutls.so.4: cannot open shared object file: No such file or directory
[0523/111545.123488:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl-nss.so.4: cannot open shared object file: No such file or directory
[0523/111545.123492:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl.so.4: cannot open shared object file: No such file or directory
```

The editor crashes both when extensions are installed and when no extensions are installed.

### Notify maintainers

@ryantm 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.3, NixOS, 23.05 (Stoat), 23.05.20230521.9356eea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(chronicc): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233576
