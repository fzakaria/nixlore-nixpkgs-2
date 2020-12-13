From: "gtorrico" <gtorrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme service fails at step NAMESPACE spawning
Date: Sun, 13 Dec 2020 20:45:34 +0000
Message-ID: <103121.c744065969@nixpkgs.nixlore.dev>
In-Reply-To: <103121@nixpkgs.nixlore.dev>
References: <103121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103121#issuecomment-744065969
X-GitHub-Login: gtorrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @m1cr0man, I did try running the commands as well as setting `PrivateTmp = false`, but still got the same error:
```
[15:39] gtorrico@localhost ~/work/nixos-confs git[enable-acme:6b4f10]
% sudo systemd-tmpfiles --clean && echo "\ncleaned\n" && sudo systemd-tmpfiles --clean && echo "\ncreated\n" && sudo systemctl start acme-example.org.service
[sudo] password for gtorrico:

cleaned


created
Job for acme-example.org.service failed because the control process exited with error code.
See "systemctl status acme-example.org.service" and "journalctl -xe" for details.

[15:39] gtorrico@localhost ~/work/nixos-confs git[enable-acme:6b4f10]
%
Dec 13 15:39:44 localhost systemd[1]: Starting Renew ACME certificate for example.org...                                    ~/work/nixos-confs
Dec 13 15:39:44 localhost systemd[6642]: acme-example.org.service: Failed to set up mount namespacing: /run/systemd/unit-root/tmp/accounts: No such file or directory
Dec 13 15:39:44 localhost systemd[6642]: acme-example.org.service: Failed at step NAMESPACE spawning /nix/store/6gc4smw6raih3wy6si07aqd0q9cpls2m-unit-script-acme-torling.us-start/bin/acme-torling.us-start: No such file or directory
Dec 13 15:39:44 localhost systemd[1]: acme-example.org.service: Main process exited, code=exited, status=226/NAMESPACE
Dec 13 15:39:44 localhost systemd[1]: acme-example.org.service: Failed with result 'exit-code'.
Dec 13 15:39:44 localhost systemd[1]: Failed to start Renew ACME certificate for example.org.

[15:39] gtorrico@localhost ~/work/nixos-confs git[enable-acme:6b4f10]
% sudo systemctl --version
systemd 246 (246)
+PAM +AUDIT -SELINUX +IMA +APPARMOR +SMACK -SYSVINIT +UTMP +LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 -ZSTD +SECCOMP +BLKID -ELFUTILS +KMOD +IDN2 -IDN +PCRE2 default-hierarchy=unified
```

I pasted the version of `systemd` in case it helps at all. For now I'll just continue running `certbot` to manually update my certificates.
