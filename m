From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add keyd service and test
Date: Sun, 19 Mar 2023 16:54:14 +0000
Message-ID: <221321.c1475320086@nixpkgs.nixlore.dev>
In-Reply-To: <221321@nixpkgs.nixlore.dev>
References: <221321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221321#issuecomment-1475320086
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemd _system_ services can be run as arbitrary users/groups by setting `User/Group/DynamicUser`. this is different from systemd _user_ services which run in the context of a user service manager and can only run as that user (to first approximation). `keyd` should continue to run as a system service, but not with uid/gid 0 if that's at all possible. (that kanata can do it is a sign in favor of this)

I am not sure if this is possible due to the following reasons which I have researched. I wrote this as in kanata (only this, without extra hardening):
``` nix
hardware.uinput.enable = true;
...
{
  DynamicUser = true;
  DeviceAllow = [
      "/dev/uinput rw"
      "char-input r"
  ];
  SupplementaryGroups = with config.users.groups; [
      input.name
      uinput.name
  ];
}
```
But it didn't work because of the error: `failed to open /dev/input/event-*. Permission denied`. So I added `"/dev/input rw"` to the allowed devices. The error remained. I tried writing 20 entries like this `/dev/input/event0 /dev/input/event1 ...`. Almost all errors are gone, but two errors remain:
```
failed to open /dev/input/event11
failed to open /dev/input/event10
```
I looked at `ls -l /dev/input/`, these events are gone, however, they are present without the `DynamicUser` option. Is this a sign that `dynamicuser` cannot be applied here? I've read a couple of articles about DynamicUser options, reviewed similar files inside the `nixpkgs` repository, and it looks like this could be the answer, but it's probably not an "error" on the systemd side.

If necessary, I can try to ask the `keyd` developer about it.
