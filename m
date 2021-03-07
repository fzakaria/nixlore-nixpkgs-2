From: "tyrion" <tyrion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cfdyndns timer does not start on 20.09
Date: Sun, 07 Mar 2021 15:02:07 +0000
Message-ID: <115336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115336
X-GitHub-Login: tyrion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering why my dns record was not being updated and I noticed that the timer of cfdyndns appears to be broken (at least on nixos 20.09).


```
$ journalctl -u cfdyndns.timer
/nix/store/pxjfxdaz8cfr3n4p627p7bcavchbchvn-unit-cfdyndns.timer/cfdyndns.timer:4: Failed to parse calendar specification, ignoring: 5 minutes
cfdyndns.timer: Timer unit lacks value setting. Refusing.
cfdyndns.timer: Cannot add dependency job, ignoring: Unit cfdyndns.timer has a bad unit file setting.
```

The content of the timer is:

```
$ cat /nix/store/pxjfxdaz8cfr3n4p627p7bcavchbchvn-unit-cfdyndns.timer/cfdyndns.timer
[Unit]

[Timer]
OnCalendar=5 minutes
```

I do not know much about systemd, however it seems "5 minutes" may not be correct for calendar?
```
$ systemd-analyze calendar "5 minutes"
Failed to parse calendar specification '5 minutes': Invalid argument
Hint: this expression is a valid timespan. Use 'systemd-analyze timespan "5 minutes"' instead?
```

**Notify maintainers**
@felschr @flokli @colemickens

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115336
