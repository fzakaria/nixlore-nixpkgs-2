From: "RTUnreal" <RTUnreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fail2ban doesn't include all filters in output
Date: Fri, 17 Jun 2022 12:22:20 +0000
Message-ID: <178015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178015
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Not all filters are copied to the store. The following filters are missing in the store:
- [/etc/fail2ban/filter.d/monitorix.conf](https://github.com/fail2ban/fail2ban/blob/master/config/filter.d/monitorix.conf)
- [/etc/fail2ban/filter.d/mssql-auth.conf](https://github.com/fail2ban/fail2ban/blob/master/config/filter.d/mssql-auth.conf)
- [/etc/fail2ban/filter.d/nginx-bad-request.conf](https://github.com/fail2ban/fail2ban/blob/master/config/filter.d/nginx-bad-request.conf)
- [/etc/fail2ban/filter.d/scanlogd.conf](https://github.com/fail2ban/fail2ban/blob/master/config/filter.d/scanlogd.conf)

### Steps To Reproduce
Steps to reproduce the behavior:
1. set the following options in configuration.nix:
```nix
services.fail2ban = {
  enable = true;
  jails = {
    nginx-bad-request = ''
      enabled  = true
      action   = iptables-allports
      findtime = 600
      bantime  = 86400
      maxretry = 5
    '';
  };
};
```
2. The filter files are missing and the fail2ban.service shows an error for the jail `ERROR Jail 'nginx-bad-request' skipped, because of wrong configuration: Unable to read the filter 'nginx-bad-request'`

### Expected behavior
These files should show up in the /etc/fail2ban/filter.d/ directory as well as in the /nix/store

### Additional context
The copied store is /nix/store/p1jd6xzd16kbcvpk3cxknz9pd424hjwx-fail2ban-0.11.2

### Notify maintainers

@edolstra @lovek323 @fpletz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.46, NixOS, 22.05 (Quokka), 22.05.926.8b538fcb329`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178015
