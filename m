From: "davispuh" <davispuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to set up credentials: Protocol error with systemd 254
Date: Sat, 10 May 2025 20:06:37 +0000
Message-ID: <258371.c2869136070@nixpkgs.nixlore.dev>
In-Reply-To: <258371@nixpkgs.nixlore.dev>
References: <258371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258371#issuecomment-2869136070
X-GitHub-Login: davispuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered different issue with same error message. This is completely unrelated to NixOS but this thread seems good place for future reference and others 😄

Thanks to @aither64 comment above I found my issue is similar with his AppArmor profile issue.

In my case I'm running LXC container with openSUSE on Proxmox and inside LXC `agetty` fails to start with
```
container-getty@1.service: Failed to set up credentials: Protocol error
container-getty@1.service: Failed at step CREDENTIALS spawning /sbin/agetty: Protocol error
```
In Proxmox dmesg I see
```
audit: type=1400 audit(1746902438.020:570): apparmor="DENIED" operation="mount" class="mount" info="failed flags match" error=-13 profile="lxc-101_</var/lib/lxc>" name="/dev/shm/" pid=248129 comm="(sd-mkdcreds)" fstype="ramfs" srcname="ramfs" flags="rw, nosuid, nodev, noexec"
audit: type=1400 audit(1746902438.020:571): apparmor="DENIED" operation="mount" class="mount" info="failed flags match" error=-13 profile="lxc-101_</var/lib/lxc>" name="/dev/shm/" pid=248129 comm="(sd-mkdcreds)" flags="ro, nosuid, nodev, noexec, remount, bind"
```
So looks like it fails because trying to mount `/dev/shm` with different flags.

One weird thing is that I have another openSUSE LXC with same software versions but it doesn't happen there.

I found that in failing LXC I have
`/run/systemd/system/service.d/zzz-lxc-service.conf`
```
[Service]
ProcSubset=all
ProtectProc=default
ProtectControlGroups=no
ProtectKernelTunables=no
NoNewPrivileges=no
LoadCredential=
PrivateNetwork=no
```
So here that `LoadCredential` comes from. In working LXC this file is not present. Also in `container-getty@.service` there is `Type=idle` so it seems different thing than above issue.

I figured out that LXC with `Features: nested=1` causes `zzz-lxc-service.conf` to not be present while without it's present.
Another thing I realized is that this used work fine before updating from `systemd 254 (254.15+suse.93.g957aeb6452)` (works fine) to `systemd 254 (254.24+suse.148.g83b9060b6e)` (stuff breaks)

Right now I don't know how to actually fix it other than using `nested=1` workaround.
