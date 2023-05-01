From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cage: hangs on startup
Date: Mon, 01 May 2023 07:21:46 +0000
Message-ID: <229235.c1529433908@nixpkgs.nixlore.dev>
In-Reply-To: <229235@nixpkgs.nixlore.dev>
References: <229235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229235#issuecomment-1529433908
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sometimes (very rarely) does seem to work.

Updating to the latest upstream cage doesn't help.

Not all cage output gets sent to the journal correctly: when I add '-v' I only rarely see the version in `journalctl`. I ended up moving cage to tty2 and sending the output to `journal+console`. That finally reveals something helpful:

```
libseat: Could not take the device: No such device
session: Failed to open device: '/dev/dri/card0': Resource temporarily unavailable
backend: Found 0 GPUs, cannot create backend
backend: Failed to open any DRM device
cage: Unable to create the wlroots backend
```
