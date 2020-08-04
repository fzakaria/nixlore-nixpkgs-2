From: "christianlask" <christianlask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sshd: AuthorizedKeysCommand permissions problem
Date: Tue, 04 Aug 2020 10:45:04 +0000
Message-ID: <94653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94653
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I tried to use an `AuthorizedKeysCommand` in the configuration of the `SSHd` to obtain the public key of a user that tries to login from a LDAP server. 

This does not work, though, because `SSHd` has fairly strict requirements with regard to the permissions of the executable that is the `AuthorizedKeysCommand`. Those lead to the following error:

> Aug 04 11:50:37 jupiter sshd[834]: error: Unsafe AuthorizedKeysCommand "/nix/store/a55lgi2qlrar4ppwllbhk2wl4xby54vc-ldap-sshkey/bin/ldap-sshkey": bad ownership or modes for directory /nix/store

`ldap-sshkey` is in this case a custom package containing a shellscript that uses `ldapsearch` to obtain the SSH keys from the ldap server.  (When called manually, I can confirm that the script works as intended.) 

The permissions are as follows:

```
# stat -c '%A %U %G' /nix/store/a55lgi2qlrar4ppwllbhk2wl4xby54vc-ldap-sshkey/bin/ldap-sshkey
-r-xr-xr-x root root
```

Those should be okay. The problem is, however, that `SSHd` checks the whole path. And `/nix/store` itself has the following permissions: 

```
# stat -C '%A %U %G' /nix/store
drwxrwxr-t root nixbld
```

Those are alas not okay. Hence the error message above. 

I am not sure how to enable `AuthorizedKeysCommand` without some tricky workaround. The way I did it now (install a package as `systemPackage` and reference it in the `SSHd` configuration looks clean and correct to me, but does not work.

This does not work when using `services.openssh.extraConfig` to add the `AuthorizedKeysCommand` configuration, nor does it work when using the option `services.openssh.authorizedKeysCommand` introduced with https://github.com/NixOS/nixpkgs/pull/82413.

**To Reproduce**
Steps to reproduce the behavior:
1. Add some ${ssh_key_obtaining_package}/bin/executable to `services.openssh.authorizedKeysCommand`
2. Rebuild NixOS.
3. Try to login using SSH and obverse the log. 

**Expected behavior**
A clear and concise description of what you expected to happen.

I would expect the `SSHd` to use the given `authorizedKeysCommand` to obtain the public SSH key for that particular user and grant access based on that.

**Notify maintainers**
@aanderse 

**Metadata**
```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.54, NixOS, 20.09pre236721.840c782d507 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre236721.840c782d507"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94653
