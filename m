From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Thu, 27 Jan 2022 21:46:26 +0000
Message-ID: <156858.c1023667175@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1023667175
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand the downside of compiling systemd with polkit when it seems to be falling back gracefully when it notices it isn't available at runtime, like in the following scenario:

```
❯ systemctl stop journald
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====
Authentication is required to stop 'journald.service'.
Authenticating as: hexa
Password: 
```

vs.

```
$ systemctl stop journald
Failed to stop journald.service: Access denied
See system logs and 'systemctl status journald.service' for details.
```
