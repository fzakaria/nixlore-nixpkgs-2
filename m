From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opensmtpd's offline enqueuing not working due to permission issue
Date: Sun, 17 Sep 2023 14:27:35 +0000
Message-ID: <255691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255691
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On one of my machines, the `/var/spool/smtpd/offline` directory contains a few emails:
```
$ ls -l /var/spool/smtpd/offline/
total 14K
4.5K -rw------- 1 root smtpq 1.2K Dec 23  2021 1640290185.XXXX5df0ax
4.5K -rw------- 1 root smtpq  757 Dec 23  2021 1640290185.XXXXM2vImM
4.5K -rw------- 1 root smtpq  840 May 21  2022 1653143114.XXXXM5Thld
```

When the machine boots, `opensmtpd` tries to enqueue these emails but it fails due to permission issues:
```
2023-09-17T13:57:13.024720+00:00 miniserv daemon.info smtpd[1879]: sendmail: this program must be setgid smtpq
2023-09-17T13:57:13.052860+00:00 miniserv daemon.info smtpd[1883]: sendmail: this program must be setgid smtpq
2023-09-17T13:57:13.086671+00:00 miniserv mail.err smtpd[1754]: warn: smtpd: couldn't enqueue offline message /var/spool/smtpd/offline/1640290185.XXXXM2vImM; smtpctl exited abnormally
2023-09-17T13:57:13.166309+00:00 miniserv daemon.info smtpd[1880]: sendmail: this program must be setgid smtpq
2023-09-17T13:57:13.198520+00:00 miniserv mail.err smtpd[1754]: warn: smtpd: couldn't enqueue offline message /var/spool/smtpd/offline/1640290185.XXXX5df0ax; smtpctl exited abnormally
2023-09-17T13:57:13.235752+00:00 miniserv mail.err smtpd[1754]: warn: smtpd: couldn't enqueue offline message /var/spool/smtpd/offline/1653143114.XXXXM5Thld; smtpctl exited abnormally
```

### Expected behavior

I expected the emails in `/var/spool/smtpd/offline/` to be delivered.

### Additional context

I thought `smtpd` was calling `sendmail` to enqueue the emails, so I tried prepending `/run/wrappers/bin` to the opensmtpd service's `$PATH`, so that `smtpd` called the setuid wrapper rather than the `sendmail` binary directly.

However, this did not work. It seems that opensmtpd is not calling the `sendmail` binary, but rather, it's calling the `smtpctl` binary but running it with the `sendmail` name:

https://github.com/OpenSMTPD/OpenSMTPD/blob/8566f1cde1775c0a0c9d80d6589d5a4d0d8dc3a2/usr.sbin/smtpd/smtpd.c#L1780-L1794

So the actual binary comes from the `PATH_SMTPCTL` definition, which is defined in `usr.sbin/smtpd/smtpd.h` but also multiple `Makefile.in` files, and seems to be hardcoded to the `smtpctl` binary, rather than the setuid wrapper.

As far as I can tell, this seems to be the reason for why `sendmail/smtpctl` fails to run due to lack of permissions.

### Notify maintainers

@obadz @Ekleog

Also CC'ing @romildo due to #89962, which is related to this issue.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.53, NixOS, 23.05 (Stoat), 23.05.git.edf339a05646`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nixdev/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255691
