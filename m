From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUPS fails to start due to missing gutenprint
Date: Fri, 31 Mar 2023 21:09:02 +0000
Message-ID: <224131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224131
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
CUPS fails to start due to missing gutenprint

### Steps To Reproduce
Update system?

### Expected behavior
Cups starts

### Logs
```
cups-pre-start[1550]: /nix/store/szcjgs0larwglkb121m9y6ms11ayf0qi-unit-script-cups-pre-start/bin/cups-pre-start: line 37: /nix/store/94nfgny9q8zkg3afi7ji87dpd7zzq3ic-gutenprint-5.3.4/bin/cups-genppdupdate: cannot execute: required file not found
cups.service: Control process exited, code=exited, status=127/n/a
```

But:

```console
# stat /nix/store/94nfgny9q8zkg3afi7ji87dpd7zzq3ic-gutenprint-5.3.4/bin/cups-genppdupdate
  File: /nix/store/94nfgny9q8zkg3afi7ji87dpd7zzq3ic-gutenprint-5.3.4/bin/cups-genppdupdate
  Size: 28994     	Blocks: 64         IO Block: 4096   regular file
Device: 0,31	Inode: 89053033    Links: 1
Access: (0555/-r-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2023-03-31 11:41:28.000000000 -0700
Modify: 1969-12-31 16:00:01.000000000 -0800
Change: 2023-03-31 11:41:29.067238136 -0700
 Birth: 2023-03-31 11:41:28.637238523 -0700
```

### Additional context
```
  services.printing.enable = true;
  services.printing.drivers = [ pkgs.gutenprint ];
```

### Notify maintainers

@matthewbauer 

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat), 23.05pre469482.e3652e0735f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(mpiechotka): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224131
