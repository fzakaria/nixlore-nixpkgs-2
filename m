From: "curbengh" <curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot enable Google Authenticator TOTP for sshd
Date: Thu, 04 Mar 2021 03:18:50 +0000
Message-ID: <115044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115044
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Enabling Google Authenticator TOTP via pam services for sshd has no effect.

Possibly related: https://github.com/NixOS/nixpkgs/issues/18503

**To Reproduce**
1. Setup [googleAuthenticator](https://mdleom.com/blog/2020/03/04/caddy-nixos-part-2/#Enables-2FA-OTP-for-login) token

2.
```
  users = {
    mutableUsers = false;

    users = {
      root = {
        hashedPassword = "*";
      };
      curben = {
        passwordFile = "xxx";
        isNormalUser = true;
        extraGroups = [ "wheel" ];
        openssh.authorizedKeys.keys = [ "ssh-ed25519 xxx" ];
      };
    };
  };

  security.pam.services = {
    login.googleAuthenticator.enable = true;
    sshd.googleAuthenticator.enable = true;
    sudo.googleAuthenticator.enable = true;
  };


  services.openssh = {
    enable = true;
    permitRootLogin = "no";
    passwordAuthentication = false;
    extraConfig =
      ''
        AuthenticationMethods publickey,keyboard-interactive
      '';
  };
```

```
$ cat /etc/pam.d/sshd
auth required pam_deny.so

$ cat /etc/pam.d/login
auth required pam_unix.so nullok  likeauth
auth required /nix/store/yg4cdf21frfkhjybzxsqjhr0i70zrslh-google-authenticator-libpam-1.09/lib/security/pam_google_authenticator.so no_increment_hotp
auth sufficient pam_unix.so nullok  likeauth try_first_pass
auth required pam_deny.so

$ cat /etc/pam.d/sudo
auth required pam_unix.so   likeauth
auth required /nix/store/yg4cdf21frfkhjybzxsqjhr0i70zrslh-google-authenticator-libpam-1.09/lib/security/pam_google_authenticator.so no_increment_hotp
auth sufficient pam_unix.so   likeauth try_first_pass
auth required pam_deny.so
```

**Expected behavior**
`/etc/pam.d/sshd` should have `pam_google_authenticator.so`.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.100-hardened1, NixOS, 20.09.3343.8d82c865b41 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115044
