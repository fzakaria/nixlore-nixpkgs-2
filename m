From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keepassxc can't load libbotan-2.so.19
Date: Wed, 21 Sep 2022 10:11:34 +0000
Message-ID: <192226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192226
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

keepassxc stopped working recently (I'm currently running a bisect)

### Steps To Reproduce

1. install keepassxc
2. run `keepassxc` or `keepassxc-cli`
3. it fails about a botan lib error

I'm not sure, but it may seem to work if you had a previously working keepassxc and the lib, so it's better to use the nixos test with the VM. 🤷‍♀️

### Expected behavior

keepassxc shouldn't crash

### Screenshots

`nix-build nixos/tests/keepassxc.nix` output

```
subtest: Can create database and entry with CLI
machine: must succeed: su - alice -c 'keepassxc-cli db-create -k foo.keyfile foo.kdbx' >&2 &
(finished: must succeed: su - alice -c 'keepassxc-cli db-create -k foo.keyfile foo.kdbx' >&2 &, in 0.06 seconds)
machine: must succeed: su - alice -c 'keepassxc-cli add --no-password -k foo.keyfile foo.kdbx bar' >&2 &
machine # [   17.497271] su[985]: Successful su for alice by root
machine # [   17.504461] su[985]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
(finished: must succeed: su - alice -c 'keepassxc-cli add --no-password -k foo.keyfile foo.kdbx bar' >&2 &, in 0.08 seconds)
(finished: subtest: Can create database and entry with CLI, in 0.13 seconds)
subtest: Ensure KeePassXC starts
machine: must succeed: su - alice -c 'keepassxc >&2 &' >&2 &
machine # [   17.570614] su[990]: Successful su for alice by root
machine # [   17.594655] su[990]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
(finished: must succeed: su - alice -c 'keepassxc >&2 &' >&2 &, in 0.14 seconds)
machine: waiting for KeePassXC 2.7.1 to appear on screen
machine: sending monitor command: screendump /build/tmplsy6fqtu/ppm
machine: waiting for monitor prompt
(finished: waiting for monitor prompt, in 0.01 seconds)
(finished: sending monitor command: screendump /build/tmplsy6fqtu/ppm, in 0.01 seconds)
machine # [   17.735390] su[995]: Successful su for alice by root
machine # [   17.760768] su[995]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # [   17.840780] su[995]: pam_unix(su:session): session closed for user alice
machine # /run/current-system/sw/bin/keepassxc-cli: error while loading shared libraries: libbotan-2.so.19: cannot open shared object file: No such file or directory
machine # /run/current-system/sw/bin/keepassxc-cli: error while loading shared libraries: libbotan-2.so.19: cannot open shared object file: No such file or directory
machine # /run/current-system/sw/bin/keepassxc: error while loading shared libraries: libbotan-2.so.19: cannot open shared object file: No such file or directory
machine # [   18.072553] su[990]: pam_unix(su:session): session closed for user alice
machine # [   18.073625] su[985]: pam_unix(su:session): session closed for user alice
machine: sending monitor command: screendump /build/tmpvs927j3q/ppm
machine: waiting for monitor prompt
(finished: waiting for monitor prompt, in 0.01 seconds)
(finished: sending monitor command: screendump /build/tmpvs927j3q/ppm, in 0.01 seconds)
```


### Notify maintainers

@jonafato @turion 

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.1-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20220918.f677051`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/iw3xi0bfszikb0dmyywp7pm590jvbqvs-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192226
