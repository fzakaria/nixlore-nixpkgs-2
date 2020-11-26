From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd timers treat all timezones as UTC
Date: Thu, 26 Nov 2020 16:30:12 +0000
Message-ID: <105049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105049
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The `OnCalendar` field of systemd timer units is treated as UTC, even if a different timezone is specified.

**To Reproduce**

1. Declare a trivial service and make it start at midnight on some non-UTC timezone:

```nix
{                                                                                            
  systemd.services.foo = {                                                                   
    script = "true";                                                                         
    startAt = "00:00:00 Pacific/Auckland";                                                      
  };                                                                                         
}
```

2. Run `systemctl status foo.timer` and observe that the `Trigger` field says midnight UTC (in my case, `Fri 2020-11-27 01:00:00 CET`).

**Expected behavior**

In this case, the `Trigger` field should say `Fri 2020-11-27 12:00:00 CET` (or `Fri 2020-11-27 11:00:00 UTC`).

**Additional context**

- I have tested this with two different non-UTC timezones.
- `systemd-analyze calendar "00:00:00 Pacific/Auckland"` on the same machine gives the **correct** result, so this is linked to timer units.
- I am using the systemd package from the NixOS 20.09 release, version 246.
- I could not reproduce the issue on an Arch Linux server (systemd 246.4-1-arch), so it's (probably) a NixOS problem.

**Notify maintainers**

@edolstra @andir @flokli @Kloenk 

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.64, NixOS, 20.09.20201125.7a7bae5 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201118_79aa7d9`
 - channels(root): `"nixos-20.09.1721.896270d629e"`
 - channels(n): `"home-manager"`
 - nixpkgs: `/nix/store/c0ri3lxx3ymf3spqlhz7dkycmf8fwd3w-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105049
