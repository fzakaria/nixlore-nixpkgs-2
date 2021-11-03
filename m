From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shutter: segfaults on start
Date: Wed, 03 Nov 2021 13:34:31 +0000
Message-ID: <144448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144448
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Attempting to run `shutter` results in a segfault.

### Steps To Reproduce

1. `nix-shell -p shutter --run 'shutter'`

### Expected behavior

Functional screenshot application

### Screenshots
```console
$ nix-shell -p shutter --run 'shutter'
[...]
INFO: new upload-plugin information detected - /nix/store/ai96b1bcrzg3gyck19iiqfp6syywdkjf-shutter-0.99/share/shutter/resources/system/upload_plugins/upload/vgyme

(.shutter-wrapped:945467): Wnck-WARNING **: 14:25:00.627: libwnck is designed to work in X11 only, no valid display found
Can't use an undefined value as an ARRAY reference at /nix/store/ai96b1bcrzg3gyck19iiqfp6syywdkjf-shutter-0.99/bin/.shutter-wrapped line 4926, <DATA> line 19.
	Shutter::App::fct_get_program_model() called at /nix/store/ai96b1bcrzg3gyck19iiqfp6syywdkjf-shutter-0.99/bin/.shutter-wrapped line 1400
	Shutter::App::STARTUP(Shutter::App=HASH(0x5929270)) called at /nix/store/7gj5276nzikplypnwq7q2b0nk88i5hh3-perl5.34.0-Glib-Object-Introspection-0.049/lib/perl5/site_perl/5.34.0/x86_64-linux-thread-multi/Glib/Object/Introspection.pm line 67
	Glib::Object::Introspection::__ANON__(Shutter::App=HASH(0x5929270)) called at /nix/store/ai96b1bcrzg3gyck19iiqfp6syywdkjf-shutter-0.99/bin/.shutter-wrapped line 10849

type_changed was emitted by widget Gtk3::ComboBoxText=HASH(0x5c209c8)

qvalue_changed was emitted by widget Gtk3::HScale=HASH(0x5c20b18)
/run/user/1000/nix-shell-945157-0/rc: line 1: 945467 Segmentation fault      (core dumped) shutter
nix-shell -p shutter --run 'shutter'  6,18s user 2,25s system 47% cpu 17,836 total

$ coredumpctl info
           PID: 945467 (.shutter-wrappe)
           UID: 1000 (nicoo)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Wed 2021-11-03 14:25:00 CET (3min 8s ago)
  Command Line: /nix/store/ypr273yvmr07n5n1w1gbcqnhpw7lbbvz-perl-5.34.0/bin/perl /nix/store/ai96b1bcrzg3gyck19iiqfp6syywdkjf-shutter-0.99/bin/.shutter-wrapped
    Executable: /nix/store/ypr273yvmr07n5n1w1gbcqnhpw7lbbvz-perl-5.34.0/bin/perl
 Control Group: /user.slice/user-1000.slice/session-1.scope
          Unit: session-1.scope
         Slice: user-1000.slice
       Session: 1
     Owner UID: 1000 (nicoo)
       Boot ID: cf4a714682204297892a78ffe562104d
    Machine ID: 331096832eb9459ca33e53cbc74ec00a
      Hostname: xenon
       Storage: /var/lib/systemd/coredump/core.\x2eshutter-wrappe.1000.cf4a714682204297892a78ffe562104d.945467.1635945900000000.lz4 (present)
     Disk Size: 22.9M
       Message: Process 945467 (.shutter-wrappe) of user 1000 dumped core.
```
### Additional context

See [`shutter.log`](https://github.com/NixOS/nixpkgs/files/7467849/shutter.log) for the whole console output.
I can provide the coredump if desired, but maintainers can presumably reproduce this locally.

### Notify maintainers

@Artturin @bjornfor

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.75, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(nicoo): `"home-manager"`
 - channels(root): `"nixos-21.11pre324423.34ad3ffe08a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ pkgs.shutter ]
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144448
