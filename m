From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/znc: harden systemd unit
Date: Fri, 21 May 2021 09:27:39 +0000
Message-ID: <122241.c845817910@nixpkgs.nixlore.dev>
In-Reply-To: <122241@nixpkgs.nixlore.dev>
References: <122241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122241#issuecomment-845817910
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite sure this breaks using chown on ie. https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/networking/znc/default.nix#L276

Currently getting 

```
May 21 11:23:54 tutti znc-pre-start[1674]: znc is set to be system-managed. Now deleting old znc.conf file to be regenerated.
May 21 11:23:54 tutti znc-pre-start[1674]: No znc.conf file found in /var/lib/znc. Creating one now.
May 21 11:23:54 tutti systemd-coredump[1682]: Process 1680 (chown) of user 128 dumped core.
May 21 11:23:54 tutti znc-pre-start[1674]: /nix/store/l9aigmli01ydzd8cf93mls41hmh2bgkj-unit-script-znc-pre-start/bin/znc-pre-start: line 15:  1680 Bad system call         (core dumped) chown znc /var/lib/znc/configs/znc.conf
```
