From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: borgmatic: core dump when running systemd service
Date: Wed, 17 Nov 2021 22:49:19 +0000
Message-ID: <146441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146441
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running the borgmatic service, it coredumps.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configuration:
```
 services.borgmatic = { 
    enable = true;
    settings = { 
      location = { 
        repositories = [ 
          "REDACTED@REDACTED.repo.borgbase.com:repo"
        ];  
        source_directories = [ 
          "/var/lib/containers/nextcloud"
        ];  
      };  
      storage = { 
        compression = "auto,zstd";
        archive_name_format = "{hostname}-{now:%Y-%m-%d-%H%M%S}";
        encryption_passcommand = "${pkgs.coreutils}/bin/cat /REDACTED";
        ssh_command = "${pkgs.openssh}/bin/ssh -i /REDACTED";
      };  
      retention = { 
        keep_daily = 3;
        keep_weekly = 4;
        keep_monthly = 12; 
        keep_yearly = 2;
        prefix = "{hostname}-";
      };  

    };  
  };  


```
2. systemctl start borgmatic
3. journalctl -xe -u borgmatic
```
Nov 17 23:38:19 foo systemd-coredump[76622]: Process 76620 ((inhibit)) of user 0 dumped core.
░░ Subject: Process 76620 ((inhibit)) dumped core
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ Documentation: man:core(5)
░░ 
░░ Process 76620 ((inhibit)) crashed and dumped core.
░░ 
░░ This usually indicates a programming error in the crashing program and
░░ should be reported to its vendor as a bug.
Nov 17 23:38:19 foo systemd-inhibit[76619]: /nix/store/vvhiimbmyjlqlvdbymfyazsgy3rz415v-borgmatic-1.5.12/bin/borgmatic terminated by si>
Nov 17 23:38:19 foo systemd[1]: borgmatic.service: Main process exited, code=exited, status=1/FAILURE
Nov 17 23:38:19 foo systemd[1]: borgmatic.service: Failed with result 'exit-code'.
Nov 17 23:38:19 foo systemd[1]: Failed to start borgmatic backup.
░░ Subject: Unit borgmatic.service has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ Unit borgmatic.service has failed.
░░ 
░░ The result is RESULT.

```

### Expected behavior
A backup occurs

### Additional context
If I run the command of `systemd cat borgmatic` manually, everything works fine

### Notify maintainers
@imlonghao 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.18, NixOS, 21.05.4116.46251a79f75 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.4116.46251a79f75"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: options.services.borgmatic
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146441
