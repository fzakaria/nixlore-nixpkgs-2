From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Wed, 16 Nov 2022 18:33:05 +0000
Message-ID: <199599.c1317492013@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1317492013
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I implemented reading `/proc/self/exe` to get the program name but it actually does not work for setgid binaries: https://github.com/NixOS/nixpkgs/commit/0c547bbba94637a3eaf9bfe4a55bd3a21eef71ea
They cannot open `/proc/self/exe`:

```
$ su -l regular -c '/run/wrappers/bin/sgid_root_busybox id -u'
machine # [  129.044596] su[890]: Successful su for regular by root
machine # [  129.048248] su[890]: pam_unix(su:session): session opened for user regular(uid=1000) by (uid=0)
machine # Cannot open /proc/self/exe: Permission denied
machine # [  129.059139] su[890]: pam_unix(su:session): session closed for user regular
machine # qemu-kvm: terminating on signal 2
```
