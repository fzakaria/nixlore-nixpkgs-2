From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (ssh) authentication fails for root with empty password on netboot image
Date: Sat, 17 Apr 2021 14:06:07 +0000
Message-ID: <119710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119710
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update 1: su can be "fixed" by adding `nullok` to it's `auth required pam_unix.so` line. Why `sshd` is unhappy remains to be discovered.
Update 2: the same applies to sshd, I was using `.ssh` instead of `.sshd` by mistake.
\=============
With the following module, and the default empty password:
```
{
  services.openssh = {
    enable = true;
    permitRootLogin = "yes";
    extraConfig = ''
      PermitEmptyPasswords yes
      '';
    };
  }
```

I can't access ssh, authentication fails with the following:
```
Apr 17 13:05:37 nixos sshd[1042]: Connection from 192.168.0.206 port 41760 on 192.168.0.32 port 22 rdomain ""
Apr 17 13:05:42 nixos sshd[1042]: pam_unix(sshd:auth): authentication failure; logname= uid=0 euid=0 tty=ssh ruser= rhost=192.168.0.206  user=root
Apr 17 13:05:45 nixos sshd[1042]: Failed none for root from 192.168.0.206 port 41760 ssh2
Apr 17 13:05:47 nixos sshd[1042]: Postponed keyboard-interactive for root from 192.168.0.206 port 41760 ssh2 [preauth]
Apr 17 13:05:54 nixos sshd[1042]: error: PAM: Authentication failure for root from 192.168.0.206
Apr 17 13:05:54 nixos sshd[1042]: Failed keyboard-interactive/pam for root from 192.168.0.206 port 41760 ssh2
Apr 17 13:05:54 nixos sshd[1042]: Postponed keyboard-interactive for root from 192.168.0.206 port 41760 ssh2 [preauth
```

passwd reports the following:
```
root NP 01/02/1970 -1 -1 -1 -1
```

`su root` from another user also fails, but I didn't check for logs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119710
