From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: Make /tmp on ramdisk usable again
Date: Sat, 09 Jan 2021 13:59:54 +0000
Message-ID: <107497.c757219815@nixpkgs.nixlore.dev>
In-Reply-To: <107497@nixpkgs.nixlore.dev>
References: <107497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107497#issuecomment-757219815
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After applying this change to one of my machines, the `tmp.mount` unit fails to start with:

```
Jan 09 08:44:30 albatross systemd[1]: Mounting /tmp...
Jan 09 08:44:30 albatross mount[7403]: mount: /tmp: special device tmpfs does not exist.
Jan 09 08:44:30 albatross systemd[1]: tmp.mount: Mount process exited, code=exited, status=32/n/a
Jan 09 08:44:30 albatross systemd[1]: tmp.mount: Failed with result 'exit-code'.
Jan 09 08:44:30 albatross systemd[1]: Failed to mount /tmp.
```

This documentation (https://www.freedesktop.org/software/systemd/man/systemd.mount.html) suggests that `Type` isn't necessary, but maybe for some reason it is here?
