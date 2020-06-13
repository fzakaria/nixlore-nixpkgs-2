From: "caadar" <caadar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mail (GNU Mailutils) can't send messages from systemd service via Postfix as local MTA
Date: Sat, 13 Jun 2020 19:06:28 +0000
Message-ID: <90248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90248
X-GitHub-Login: caadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Bug description**
In some cases, someone need to send mails from systemd services. The `mail` utility (from GNU Mailutils) may be used for such things. But it failes when local MTA is Postfix.

The service stuck with the following:
```
● test.service - test
     Loaded: loaded (/home/user1/.local/share/systemd/user/test.service; static; vendor preset: enabled)
     Active: activating (start) since Thu 2020-06-11 09:27:48 MSK; 11s ago
   Main PID: 15272 (bash)
     CGroup: /user.slice/user-1000.slice/user@1000.service/test.service
             ├─15272 /run/current-system/sw/bin/bash -c echo test | mail user1@localhost
             ├─15274 /run/current-system/sw/bin/mail user1@localhost
             ├─15276 sendmail -oi -f user1@localhost.localdomain -t
             └─15278 /nix/store/jjpmcv3dqjyszaqzqbjka3dyxd4hi7jc-postfix-3.4.10/bin/postdrop -r

Jun 11 09:27:48 localhost systemd[3048]: Starting test...
Jun 11 09:27:48 localhost postfix/postdrop[15278]: warning: mail_queue_enter: create file maildrop/356084.15278: Permission denied
Jun 11 09:27:58 localhost postfix/postdrop[15278]: warning: mail_queue_enter: create file maildrop/356197.15278: Permission denied
```
The main question here is why unwrapped `postdrop` started here, not expected `/run/wrappers/bin/postdrop`?

**To Reproduce**
Steps to reproduce the behavior:
1. Create test systemd service unit:
```
[Unit]
Description=test

[Service]
Type=oneshot
Environment=PATH=/run/current-system/sw/bin/
ExecStart=/run/current-system/sw/bin/bash -c "echo test | mail user1@localhost"
```
2. `systemctl --user start test.service`
3. `systemctl --user status test.service`

**Expected behavior**

`ExecStart=/run/current-system/sw/bin/bash -c "echo test | mail user1@localhost"` send mail message on systemd service start.

**Additional context**

`echo test | mail user1@localhost` from command line works as expected.

Workarounds:

1. Use
```
ExecStart=/run/current-system/sw/bin/bash -c "echo test | /run/wrappers/bin/sendmail user1@localhost"
```

2. OpenSMTPd just works.

**Metadata**
`nix-shell -p nix-info --run "nix-info -m"` output:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.46, NixOS, 20.09.git.d45fd11a81f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(user1): `""`
 - channels(root): `""`
 - nixpkgs: `/home/user1/src/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90248
