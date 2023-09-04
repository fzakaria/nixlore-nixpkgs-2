From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?msmtp:_can=E2=80=99t_use_`msmtpq`=E2=80=99s_`MSMTP`_environment?= =?utf-8?q?_variable?=
Date: Mon, 04 Sep 2023 15:52:59 +0000
Message-ID: <253282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253282
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

[According to `msmtpq`’s README:](https://github.com/marlam/msmtp-mirror/blob/8ee1b0e42f4a735c547caed35775cfe858e69d40/scripts/msmtpq/README.msmtpq#L58)

> ```none
> all config is done by exporting these environment variables
>
>   set the MSMTP var to point to the location of the msmtp executable
>     (set this only if necessary ; if it's not on the path)
> ```
Setting that environment variable does nothing when you’re using the version of `msmtpq` from Nixpkgs.

### Steps To Reproduce

1. Create a file named `fake-msmtp.sh` that contains this:
```bash
#!/usr/bin/env bash
# 🅭🄍1.0 This file is dedicated to the public domain using the CC0 1.0 Universal
# Public Domain Dedication <https://creativecommons.org/publicdomain/zero/1.0/>.

echo "This is a fake version of msmtp." >&2
exit 1
```
2. Run `chmod +x fake-msmtp.sh`
2. Run `echo "message" | MSMTP="$PWD/fake-msmtp.sh" msmtpq foo@example.org`

### Expected behavior
```none
This is a fake version of msmtp.
  mail for [ foo@example.org ] : send was unsuccessful ; msmtp exit code was 1
  enqueued mail as : [ 2023-09-04-11.36.37 ] ( foo@example.org )
```
### Additional context

It looks like the build process is messing up an if statement. [The upstream source code says](https://github.com/marlam/msmtp-mirror/blob/8ee1b0e42f4a735c547caed35775cfe858e69d40/scripts/msmtpq/msmtpq#L61)
```bash
if [ "$MSMTP" = "" ] ; then  # If MSMTP is unset or empty...
  MSMTP=msmtp
elif [ ! -x "$MSMTP" ] ; then
  log -e 1 "msmtpq : can't find the msmtp executable [ $MSMTP ]"   # if not found - complain ; quit
fi
```
But when I run `nix-build -A msmtp`, `result/bin/msmtpq` says
```bash
if [ "msmtp" = "" ] ; then  # If MSMTP is unset or empty...
  MSMTP=msmtp
# elif [ ! -x "$MSMTP" ] ; then
#   log -e 1 "msmtpq : can't find the msmtp executable [ $MSMTP ]"   # if not found - complain ; quit
fi
```
`[ "msmtp" = "" ]` will always be true which means that `MSMTP=msmtp` will always get run.

### Notify maintainers

@peterhoeg

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.05 (Stoat), 23.05.3103.841889913dfd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253282
