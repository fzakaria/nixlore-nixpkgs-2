From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Wed, 26 Jan 2022 14:37:30 +0000
Message-ID: <156858.c1022257702@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1022257702
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that systemd itself uses polkit so we should test if it works without it.

Looks like so:

```
$ systemctl stop 0
Failed to stop 0.service: Access denied
See system logs and 'systemctl status 0.service' for details.
```

instead of this:

```
❯ systemctl stop 0
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====
Authentication is required to stop '0.service'.
Authenticating as: hexa
Password: 
```
