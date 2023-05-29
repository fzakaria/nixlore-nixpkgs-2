From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy.sh: use dynamic user + add defaults
Date: Mon, 29 May 2023 16:25:10 +0000
Message-ID: <234811.c1567326444@nixpkgs.nixlore.dev>
In-Reply-To: <234811@nixpkgs.nixlore.dev>
References: <234811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234811#issuecomment-1567326444
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The migration is still unsuccessful:

```
May 29 16:04:24 sd-02 systemd[1]: Starting Push notifications server...
May 29 16:04:24 sd-02 (touch)[164053]: Found pre-existing public StateDirectory= directory /var/lib/ntfy-sh, migrating to /var/lib/private/ntfy-sh.
May 29 16:04:24 sd-02 (touch)[164053]: Apparently, service previously had DynamicUser= turned off, and has now turned it on.
May 29 16:04:24 sd-02 touch[164053]: /nix/store/l6jgwxkc3jhr029vfzfwzcy28iyckwsj-coreutils-9.1/bin/touch: cannot touch '/var/lib/ntfy/user.db': Permission denied
May 29 16:04:24 sd-02 systemd[1]: ntfy-sh.service: Control process exited, code=exited, status=1/FAILURE
May 29 16:04:24 sd-02 systemd[1]: ntfy-sh.service: Failed with result 'exit-code'.
May 29 16:04:24 sd-02 systemd[1]: Failed to start Push notifications server.
```

It is possible to use `DynamicUser` while providing a specific user to sytemd's service. Thus, the creation of the required files can be done with `systemd.tmpfiles.rules` instead of `touch` and `mkdir` while setting the correct permissions
