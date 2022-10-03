From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't login with LDAP on stable
Date: Mon, 03 Oct 2022 16:40:06 +0000
Message-ID: <194249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194249
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am a few days in this endeavour to discover what is wrong with my LDAP configuration. I was able to isolate the problem by using a Ubuntu Mate VM so I could adjust the LDIF file of my LDAP test server.

I was able to get SSH LDAP support working but with GDM, LightDM and SDDM it triggers always the same problem. I confirm that the LDAP server is acessible, and even worked easily with SSH.

Moving to unstable make it work like magic.

Tested with latest stable and latest unstable at the moment (bumped both today).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure LDAP using the LDIF in context
2. Configure NixOS using the LDAP NixOS module
3. Try to login with GDM, or the login manager you chose using the "other users" feature

### Expected behavior
Successful login, but it works only on unstable.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Logs in the relevant moment
```
out 03 11:08:38 solitude unix_chkpwd[1416]: check pass; user unknown
out 03 11:08:38 solitude nslcd[843]: [856867] <passwd="pam_unix_non_existent:"> request denied by validnames option
out 03 11:08:43 solitude unix_chkpwd[1417]: check pass; user unknown
out 03 11:08:43 solitude unix_chkpwd[1417]: password check failed for user (john)
out 03 11:08:43 solitude gdm-password][1412]: pam_unix(gdm-password:auth): authentication failure; logname= uid=0 euid=0 tty=/dev/tty7 ruser= rhost=  user=john
out 03 11:08:43 solitude gdm-password][1412]: gkr-pam: unable to locate daemon control file
out 03 11:08:43 solitude gdm-password][1412]: gkr-pam: stashed password to try later in open session
out 03 11:08:43 solitude unix_chkpwd[1418]: check pass; user unknown
out 03 11:08:43 solitude nslcd[843]: [b1cc33] <passwd="pam_unix_non_existent:"> request denied by validnames option
out 03 11:08:43 solitude unix_chkpwd[1419]: check pass; user unknown
out 03 11:08:43 solitude unix_chkpwd[1419]: password check failed for user (john)
out 03 11:08:45 solitude gdm-password][1412]: PAM 1 more authentication failure; logname= uid=0 euid=0 tty=/dev/tty7 ruser= rhost=  user=john
out 03 11:08:55 solitude kernel: usb 1-1: USB disconnect, device number 5
```
LDIF:
```
dn: ou=People,dc=example,dc=com
changetype: add
objectClass: organizationalUnit
ou: People

dn: ou=Groups,dc=example,dc=com
changetype: add
objectClass: organizationalUnit
ou: Groups

dn: cn=john,ou=Groups,dc=example,dc=com
changetype: add
objectClass: posixGroup
cn: john
gidNumber: 10000

dn: uid=john,ou=People,dc=example,dc=com
changetype: add
objectClass: inetOrgPerson
objectClass: posixAccount
objectClass: shadowAccount
uid: john
sn: Doe
givenName: John
cn: John Doe
displayName: John Doe
uidNumber: 10000
gidNumber: 10000
userPassword: johnldap
gecos: John Doe
loginShell: /bin/bash
homeDirectory: /home/ldap/john

dn: cn=mary,ou=Groups,dc=example,dc=com
changetype: add
objectClass: posixGroup
cn: mary
gidNumber: 10001

dn: uid=mary,ou=People,dc=example,dc=com
changetype: add
objectClass: inetOrgPerson
objectClass: posixAccount
objectClass: shadowAccount
uid: mary
sn: Doe
givenName: Mary
cn: Mary Doe
displayName: Mary Doe
uidNumber: 10001
gidNumber: 10001
userPassword: maryldap
gecos: Mary Doe
loginShell: /bin/bash
homeDirectory: /home/ldap/mary

```
LDAP NixOS module:
```nix
{ pkgs, lib, ... }: {
  users.ldap = {
    enable = true;
    daemon.enable = true;
    base = "dc=example,dc=com";
    bind.policy = "soft";
    bind.distinguishedName = "cn=admin,dc=example,dc=com";
    bind.passwordFile = builtins.toFile "passwd-file" "password";
    server = "ldap://192.168.100.50";
    # useTLS = true;
    loginPam = true;
    extraConfig = ''
      ldap_version 3
      # pam_password md5
      validnames /.*/i
    '';
  };
  security.pam.services.sshd.makeHomeDir = true;
  security.pam.services.gdm-launch-environment.makeHomeDir = true;
  security.pam.services.login.makeHomeDir = true;
  security.pam.services.systemd-user.makeHomeDir = true;
  systemd.services.nslcd = {
    after = [ "Network-Manager.service" ];
  };
  systemd.tmpfiles.rules = [
    "L /bin/bash - - - - /run/current-system/sw/bin/bash"
  ];
}
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194249
