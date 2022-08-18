From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Thu, 18 Aug 2022 19:20:21 +0000
Message-ID: <186963.c1219860051@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1219860051
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ohhhh no, you're right!
This is logged later:
```
Aug 16 15:59:24 nixos-macbook systemd[1]: Switching root.
Aug 16 15:59:24 nixos-macbook systemd-journald[91]: Journal stopped
Aug 16 15:59:25 nixos-macbook systemd-journald[91]: Received SIGTERM from PID 1 (systemd).
Aug 16 15:59:25 nixos-macbook systemd[1]: Successfully credited entropy passed from boot loader.
Aug 16 15:59:25 nixos-macbook systemd[1]: systemd 250.4 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID>
Aug 16 15:59:25 nixos-macbook systemd[1]: Detected architecture x86-64.
```

I just assumed the activation was done in stage2, but ofc not! Sorry for the confusion :/
