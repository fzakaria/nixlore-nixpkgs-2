From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fail2ban cannot send mail
Date: Mon, 24 Jan 2022 10:27:42 +0000
Message-ID: <156480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156480
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On a system with `service.postfix` enabled, fail2ban cannot send e-mails. Using `sendmail` as an MTA produces
```
stderr: '/nix/store/vfai0jim0db67nk9rd7ziq29jxb5n79n-bash-5.1-p8/bin/sh: line 8: sendmail: command not found'
```
Using `mail` as MTA leads to a core dump and errors such as
```
stderr: 'mail: cannot send message: Process exited on signal'
stderr: 'mail: Cannot open file /root/dead.letter: Read-only file system'
```
### Steps To Reproduce
Steps to reproduce the behavior:

1. Use the following configuration file:
```nix
{pkgs,config,...}:
{
  services.postfix.enable = true;
  services.fail2ban = {
      enable = true;
      extraPackages = [ pkgs.mailutils ];
      jails.DEFAULT = ''
        #mta = mail
        destemail = noreply@fqdn.com
        action = %(action_mw)s
      '';
    };
}
```
2. Execute
```bash
systemctl restart fail2ban.service
systemctl status fail2ban.service
```
3. Repeat steps 1. and 2., uncomment line `mta = mail` in the configuration file.

### Expected behavior
An e-mail is sent to `noreply@fqdn.com` when fail2ban starts.

### Screenshots
n/a

### Additional context
I've been able to get it to work using `mail` as an MTA and:
```nix
{
  systemd.services.fail2ban.serviceConfig = with pkgs; {
    NoNewPrivileges = lib.mkForce false;
    ProtectSystem = lib.mkForce null;
  };
}
```
Perhaps related: https://github.com/NixOS/nixpkgs/issues/103446

### Notify maintainers

@eelco @lovek323 @fpletz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.10.90, NixOS, 21.11 (Porcupine)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.16`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156480
