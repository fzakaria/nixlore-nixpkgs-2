From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.bluetooth.hsphfpd.enable results in failing telephony_client
Date: Wed, 24 Feb 2021 09:57:09 +0000
Message-ID: <114222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114222
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`hardware.bluetooth.hsphfpd.enable` results in a telephony_client service that always seems to be failing.

This _seems_ to be because it is an example client not intended to be directly used without making changes to the source file. Most notably I ran into the following line which seems to be what is triggering failure:

```
die "This is example tutorial code for developers which does nothing meaningful\n";
```

https://github.com/pali/hsphfpd-prototype/blob/d294d064879591e9570ca3f444fa3eee2f269df8/telephony_client.pl#L8

**To Reproduce**

Set `hardware.bluetooth.hsphfpd.enable = true;` in configuration.nix. Run `nixos-rebuild switch`. Check:

```
systemctl --user status telephony_client.service
```

**Expected behavior**

No failing telephony_client service. Or no telephony_client at all.

**Screenshots**

I'm on nixpkgs 71636409c3c.

```
systemctl --user status telephony_client.service
● telephony_client.service - telephony_client for hsphfpd
     Loaded: loaded (/nix/store/66rnh8nc0av86pgksjazsslvfbf5l80d-unit-telephony_client.service/telephony_>
     Active: failed (Result: exit-code) since Tue 2021-02-23 15:21:55 CET; 19h ago
   Main PID: 1732 (code=exited, status=255/EXCEPTION)
        CPU: 124ms

Feb 23 15:21:55 NVC3919 systemd[1723]: Started telephony_client for hsphfpd.
Feb 23 15:21:55 NVC3919 telephony_client.pl[1732]: This is example tutorial code for developers which doe>
Feb 23 15:21:55 NVC3919 systemd[1723]: telephony_client.service: Main process exited, code=exited, status>
Feb 23 15:21:55 NVC3919 systemd[1723]: telephony_client.service: Failed with result 'exit-code'.
```

Note the line: `This is example tutorial code for developers which doe`. This matches the following line from telephony_client.pl source code:

https://github.com/pali/hsphfpd-prototype/blob/d294d064879591e9570ca3f444fa3eee2f269df8/telephony_client.pl#L8

```
$ systemctl cat --user telephony_client.service
# /nix/store/66rnh8nc0av86pgksjazsslvfbf5l80d-unit-telephony_client.service/telephony_client.service
...
ExecStart=/nix/store/kharnl6x6mrdm7b0i0r7bclqk8p2hw3v-hsphfpd-2020-12-05/bin/telephony_client.pl
```

```
$ cat /nix/store/kharnl6x6mrdm7b0i0r7bclqk8p2hw3v-hsphfpd-2020-12-05/bin/telephony_client.pl
...
exec -a "$0" "/nix/store/kharnl6x6mrdm7b0i0r7bclqk8p2hw3v-hsphfpd-2020-12-05/bin/.telephony_client.pl-wrapped"  "$@"
```

```
$ cat /nix/store/kharnl6x6mrdm7b0i0r7bclqk8p2hw3v-hsphfpd-2020-12-05/bin/.telephony_client.pl-wrapped
#!/nix/store/n76dvh71a0kmbh1nxgf0x3n82cmiqvvk-perl-5.32.0/bin/perl
# (C) 2019 Pali

use 5.010;
use strict;
use warnings;

die "This is example tutorial code for developers which does nothing meaningful\n";
...
```

**Notify maintainers**

@gebner

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.94, NixOS, 21.03.git.71636409c3c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre268835.8c8731330b5"`
 - channels(bob.vanderlinden): `"home-manager, nixpkgs-21.03pre269329.dd65c8b2a7c"`
 - nixpkgs: `/home/bob.vanderlinden/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
module: nixos/modules/services/hardware/bluetooth.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114222
